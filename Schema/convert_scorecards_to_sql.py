#!/usr/bin/env python3
"""
Sustainability Scorecard to SQL Converter (Multi-Brand Workbook Version)

Converts Excel workbooks containing multiple brand scorecards into SQL insert statements.
Each workbook = one industry category (cleaning, clothing, etc.)
Each sheet = one brand scorecard (except SUMMARY sheet)

Usage:
    python convert_scorecards_to_sql.py cleaning_brand_scorecards.xlsx
    python convert_scorecards_to_sql.py cleaning.xlsx clothing.xlsx beauty.xlsx
    python convert_scorecards_to_sql.py *.xlsx

Output:
    Creates 'brand_imports.sql' with all INSERT statements
"""

import pandas as pd
import sys
import os
from datetime import datetime
import re

# Mapping of filename keywords to industry IDs (must match your database)
INDUSTRY_MAP = {
    'cleaning': 1,
    'fashion': 2,
    'clothing': 2,
    'apparel': 2,
    'beauty': 3,
    'personal care': 3,
    'cosmetics': 3,
    'food': 4,
    'beverage': 4,
    'home': 5,
    'furniture': 5,
    'electronics': 6,
    'packaging': 7,
}

# Criteria IDs in order (must match your database schema)
CRITERIA_IDS = {
    'A': [1, 2, 3, 4, 5],       # Category A: criteria 1-5
    'B': [6, 7, 8, 9, 10],      # Category B: criteria 6-10
    'C': [11, 12, 13, 14],      # Category C: criteria 11-14
    'D': [15, 16, 17, 18, 19],  # Category D: criteria 15-19
    'E': [20, 21, 22, 23, 24],  # Category E: criteria 20-24
    'F': [25, 26, 27, 28],      # Category F: criteria 25-28
    'G': [29, 30, 31]           # Category G: criteria 29-31
}


def escape_sql(text):
    """Escape single quotes for SQL strings."""
    if pd.isna(text) or text is None:
        return ''
    return str(text).replace("'", "''")


def get_tier_ranking(score):
    """Determine tier based on score."""
    if score >= 85:
        return 'TIER 1: REGENERATIVE LEADER'
    elif score >= 65:
        return 'TIER 2: CERTIFIED SUSTAINABLE'
    elif score >= 40:
        return 'TIER 3: MAKING PROGRESS'
    else:
        return 'TIER 4: GREENWASHING RISK'


def detect_industry_from_filename(filename):
    """Detect industry category from filename."""
    filename_lower = filename.lower()
    for keyword, industry_id in INDUSTRY_MAP.items():
        if keyword in filename_lower:
            return industry_id
    return 8  # Default to 'Other'


def parse_summary_sheet(df):
    """Parse the SUMMARY sheet to get brand scores and rankings."""
    summary_data = {}
    
    # Find the header row (contains 'Brand' and 'Total')
    header_row = None
    for idx, row in df.iterrows():
        row_str = ' '.join([str(x) for x in row.values if pd.notna(x)]).lower()
        if 'brand' in row_str and ('total' in row_str or 'score' in row_str):
            header_row = idx
            break
    
    if header_row is None:
        return summary_data
    
    # Find column indices
    headers = df.iloc[header_row].values
    brand_col = None
    score_col = None
    tier_col = None
    
    for i, h in enumerate(headers):
        h_str = str(h).lower() if pd.notna(h) else ''
        if 'brand' in h_str:
            brand_col = i
        elif 'total' in h_str or h_str == 'score':
            score_col = i
        elif 'tier' in h_str:
            tier_col = i
    
    # Extract brand data from rows after header
    for idx in range(header_row + 1, len(df)):
        row = df.iloc[idx]
        
        if brand_col is not None and pd.notna(row.iloc[brand_col]):
            brand_name = str(row.iloc[brand_col]).strip()
            if brand_name and brand_name.lower() not in ['nan', 'brand', '']:
                summary_data[brand_name] = {
                    'total_score': int(row.iloc[score_col]) if score_col and pd.notna(row.iloc[score_col]) else None,
                    'tier': str(row.iloc[tier_col]).strip() if tier_col and pd.notna(row.iloc[tier_col]) else None
                }
    
    return summary_data


def parse_brand_scorecard(df, brand_name):
    """Parse an individual brand scorecard sheet."""
    
    data = {
        'brand_name': brand_name,
        'total_score': None,
        'tier_ranking': None,
        'scores': [],  # List of (criteria_id, score, evidence)
    }
    
    current_category = None
    criteria_index = 0
    
    for idx, row in df.iterrows():
        # Get row values
        col0 = str(row.iloc[0]) if pd.notna(row.iloc[0]) else ''
        col1 = str(row.iloc[1]) if len(row) > 1 and pd.notna(row.iloc[1]) else ''
        col2 = row.iloc[2] if len(row) > 2 else None
        col3 = str(row.iloc[3]) if len(row) > 3 and pd.notna(row.iloc[3]) else ''
        
        col0_upper = col0.upper()
        
        # Detect category headers
        if 'CATEGORY A:' in col0_upper:
            current_category = 'A'
            criteria_index = 0
        elif 'CATEGORY B:' in col0_upper:
            current_category = 'B'
            criteria_index = 0
        elif 'CATEGORY C:' in col0_upper:
            current_category = 'C'
            criteria_index = 0
        elif 'CATEGORY D:' in col0_upper:
            current_category = 'D'
            criteria_index = 0
        elif 'CATEGORY E:' in col0_upper:
            current_category = 'E'
            criteria_index = 0
        elif 'CATEGORY F:' in col0_upper:
            current_category = 'F'
            criteria_index = 0
        elif 'CATEGORY G:' in col0_upper:
            current_category = 'G'
            criteria_index = 0
        elif 'TOTAL' in col0_upper and 'CATEGORY' in col0_upper:
            current_category = None
            continue
        elif 'TOTAL SCORE' in col0_upper:
            current_category = None
            continue
        
        # Skip header rows
        if 'CRITERIA' in col0_upper or 'CERTIFICATION LEVEL' in col0_upper:
            continue
        if 'MAX POINTS' in col1.upper():
            continue
        
        # Parse score rows when in a category
        if current_category and criteria_index < len(CRITERIA_IDS.get(current_category, [])):
            # Check if col2 is a valid score (number between 0 and 10)
            if pd.notna(col2):
                try:
                    score = int(float(col2))
                    if 0 <= score <= 10:
                        criteria_id = CRITERIA_IDS[current_category][criteria_index]
                        evidence = col3.strip() if col3 else ''
                        data['scores'].append((criteria_id, score, evidence))
                        criteria_index += 1
                except (ValueError, TypeError):
                    pass
    
    return data


def generate_sql(brand_data, industry_id, assessment_date):
    """Generate SQL insert statements for a brand."""
    
    sql_lines = []
    brand_name = escape_sql(brand_data['brand_name'])
    total_score = brand_data.get('total_score') or sum(s[1] for s in brand_data['scores'])
    tier = escape_sql(brand_data.get('tier_ranking') or get_tier_ranking(total_score))
    
    sql_lines.append(f"\n-- ========== {brand_data['brand_name'].upper()} ==========")
    
    # Insert brand (skip if exists)
    sql_lines.append(f"""
INSERT INTO brands (brand_name, industry_id)
SELECT '{brand_name}', {industry_id}
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = '{brand_name}');""")
    
    # Insert assessment
    sql_lines.append(f"""
INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = '{brand_name}'),
    '{assessment_date}',
    {total_score},
    '{tier}'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = '{brand_name}' AND ba.assessment_date = '{assessment_date}'
);""")
    
    # Insert individual scores
    if brand_data['scores']:
        sql_lines.append(f"""
INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = '{brand_name}' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES""")
        
        score_values = []
        for criteria_id, score, evidence in brand_data['scores']:
            evidence_escaped = escape_sql(evidence)
            score_values.append(f"    ({criteria_id}, {score}, '{evidence_escaped}')")
        
        sql_lines.append(',\n'.join(score_values))
        sql_lines.append(f""") AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = '{brand_name}' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);""")
    
    return '\n'.join(sql_lines)


def process_workbook(filepath):
    """Process a single workbook containing multiple brand scorecards."""
    
    filename = os.path.basename(filepath)
    print(f"\n{'='*60}")
    print(f"Processing: {filename}")
    print('='*60)
    
    # Detect industry from filename
    industry_id = detect_industry_from_filename(filename)
    industry_names = {1: 'Cleaning', 2: 'Fashion/Clothing', 3: 'Beauty', 4: 'Food', 5: 'Home', 6: 'Electronics', 7: 'Packaging', 8: 'Other'}
    print(f"Detected industry: {industry_names.get(industry_id, 'Other')}")
    
    # Load workbook
    xlsx = pd.ExcelFile(filepath)
    sheet_names = xlsx.sheet_names
    print(f"Found {len(sheet_names)} sheets: {sheet_names[:5]}{'...' if len(sheet_names) > 5 else ''}")
    
    # Parse summary sheet if exists
    summary_data = {}
    summary_sheet = None
    for name in sheet_names:
        if name.upper() == 'SUMMARY':
            summary_sheet = name
            break
    
    if summary_sheet:
        df_summary = pd.read_excel(xlsx, sheet_name=summary_sheet, header=None)
        summary_data = parse_summary_sheet(df_summary)
        print(f"Summary sheet found with {len(summary_data)} brands")
    
    # Get assessment date (default to today)
    assessment_date = datetime.now().strftime('%Y-%m-%d')
    
    # Process each brand sheet
    brands = []
    for sheet_name in sheet_names:
        # Skip summary sheet
        if sheet_name.upper() == 'SUMMARY':
            continue
        
        print(f"  Parsing: {sheet_name}...", end=' ')
        
        try:
            df = pd.read_excel(xlsx, sheet_name=sheet_name, header=None)
            brand_data = parse_brand_scorecard(df, sheet_name)
            
            # Supplement with summary data if available
            if sheet_name in summary_data:
                if summary_data[sheet_name].get('total_score'):
                    brand_data['total_score'] = summary_data[sheet_name]['total_score']
                if summary_data[sheet_name].get('tier'):
                    brand_data['tier_ranking'] = summary_data[sheet_name]['tier']
            
            # Calculate total if not set
            if not brand_data['total_score'] and brand_data['scores']:
                brand_data['total_score'] = sum(s[1] for s in brand_data['scores'])
            
            print(f"Score: {brand_data['total_score']}, Criteria: {len(brand_data['scores'])}")
            brands.append((brand_data, industry_id, assessment_date))
            
        except Exception as e:
            print(f"ERROR: {e}")
    
    return brands


def main():
    if len(sys.argv) < 2:
        print("Sustainability Scorecard to SQL Converter")
        print("-" * 40)
        print("\nUsage:")
        print("  python convert_scorecards_to_sql.py <workbook1.xlsx> [workbook2.xlsx] ...")
        print("\nExample:")
        print("  python convert_scorecards_to_sql.py cleaning_brand_scorecards.xlsx clothing_brand_scorecards.xlsx")
        print("\nOutput:")
        print("  Creates 'brand_imports.sql' with all INSERT statements")
        sys.exit(1)
    
    # Collect all Excel files
    excel_files = []
    for arg in sys.argv[1:]:
        if os.path.isdir(arg):
            for filename in os.listdir(arg):
                if filename.endswith('.xlsx') and not filename.startswith('~'):
                    excel_files.append(os.path.join(arg, filename))
        elif os.path.isfile(arg) and arg.endswith('.xlsx'):
            excel_files.append(arg)
        else:
            print(f"Skipping: {arg}")
    
    if not excel_files:
        print("No Excel files found!")
        sys.exit(1)
    
    print(f"\nFound {len(excel_files)} workbook(s) to process")
    
    # Process all workbooks
    all_brands = []
    for filepath in excel_files:
        brands = process_workbook(filepath)
        all_brands.extend(brands)
    
    if not all_brands:
        print("\nNo brands found!")
        sys.exit(1)
    
    # Generate SQL
    print(f"\n{'='*60}")
    print(f"Generating SQL for {len(all_brands)} brand(s)...")
    print('='*60)
    
    sql_output = f"""-- ============================================
-- AUTO-GENERATED BRAND IMPORTS
-- Generated: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}
-- Total brands: {len(all_brands)}
-- ============================================
--
-- Run this file after your main schema is set up:
--   psql sustainability_ratings < brand_imports.sql
--
"""
    
    for brand_data, industry_id, assessment_date in all_brands:
        sql_output += generate_sql(brand_data, industry_id, assessment_date)
    
    # Write output file
    output_file = 'brand_imports.sql'
    with open(output_file, 'w') as f:
        f.write(sql_output)
    
    print(f"\n✓ Created: {output_file}")
    print(f"  Contains {len(all_brands)} brand(s)")
    print(f"\nTo import into your database:")
    print(f"  psql sustainability_ratings < {output_file}")


if __name__ == '__main__':
    main()
