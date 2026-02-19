-- Sustainability Brand Ratings Database Schema
-- Based on 100-point scorecard with 7 categories (A-G)

-- ============================================
-- CORE TABLES
-- ============================================

-- Product/industry categories (Cleaning, Fashion, Food, etc.)
CREATE TABLE industry_categories (
    industry_id SERIAL PRIMARY KEY,
    industry_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- Brands being evaluated
CREATE TABLE brands (
    brand_id SERIAL PRIMARY KEY,
    brand_name VARCHAR(255) NOT NULL,
    industry_id INTEGER REFERENCES industry_categories(industry_id),
    website VARCHAR(500),
    headquarters_country VARCHAR(100),
    year_founded INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(brand_name, industry_id)
);

-- The 7 scoring categories (A-G)
CREATE TABLE scoring_categories (
    category_id SERIAL PRIMARY KEY,
    category_code CHAR(1) NOT NULL UNIQUE,
    category_name VARCHAR(255) NOT NULL,
    max_points INTEGER NOT NULL,
    priority_level VARCHAR(50),
    sort_order INTEGER
);

-- Individual criteria within each category
CREATE TABLE scoring_criteria (
    criteria_id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES scoring_categories(category_id),
    criteria_name VARCHAR(500) NOT NULL,
    max_points INTEGER NOT NULL,
    description TEXT,
    sort_order INTEGER
);

-- ============================================
-- ASSESSMENT TABLES
-- ============================================

-- Brand assessments (one per brand per assessment date)
CREATE TABLE brand_assessments (
    assessment_id SERIAL PRIMARY KEY,
    brand_id INTEGER REFERENCES brands(brand_id),
    assessment_date DATE NOT NULL,
    total_score INTEGER,
    tier_ranking VARCHAR(50),
    key_strengths TEXT,
    key_gaps TEXT,
    recommendation TEXT,
    assessor_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(brand_id, assessment_date)
);

-- Individual scores per criterion per assessment
CREATE TABLE assessment_scores (
    score_id SERIAL PRIMARY KEY,
    assessment_id INTEGER REFERENCES brand_assessments(assessment_id),
    criteria_id INTEGER REFERENCES scoring_criteria(criteria_id),
    score INTEGER NOT NULL CHECK (score >= 0),
    evidence_notes TEXT,
    source_url VARCHAR(1000),
    UNIQUE(assessment_id, criteria_id)
);

-- ============================================
-- CERTIFICATION TRACKING
-- ============================================

-- Master list of certifications
CREATE TABLE certifications (
    certification_id SERIAL PRIMARY KEY,
    certification_name VARCHAR(255) NOT NULL UNIQUE,
    certification_level VARCHAR(50), -- Premium, Strong, Industry, Basic
    point_value INTEGER,
    description TEXT,
    website VARCHAR(500)
);

-- Brand certifications (many-to-many)
CREATE TABLE brand_certifications (
    brand_certification_id SERIAL PRIMARY KEY,
    brand_id INTEGER REFERENCES brands(brand_id),
    certification_id INTEGER REFERENCES certifications(certification_id),
    year_certified INTEGER,
    expiration_date DATE,
    certification_score VARCHAR(50), -- e.g., "B Corp 110"
    verification_url VARCHAR(1000),
    UNIQUE(brand_id, certification_id)
);

-- ============================================
-- SEED DATA: Scoring Categories (A-G)
-- ============================================

INSERT INTO scoring_categories (category_code, category_name, max_points, priority_level, sort_order) VALUES
('A', 'Circular Economy & End-of-Life', 20, 'CRITICAL', 1),
('B', 'Full Transparency & Data', 20, 'CRITICAL', 2),
('C', 'Third-Party Certifications', 15, 'HIGH', 3),
('D', 'Measurable Impact Claims', 15, 'HIGH', 4),
('E', 'Business Model Integrity', 15, 'HIGH', 5),
('F', 'Social Responsibility', 10, 'MEDIUM', 6),
('G', 'Carbon & Climate Action', 5, 'MEDIUM', 7);

-- ============================================
-- SEED DATA: Scoring Criteria
-- ============================================

-- Category A: Circular Economy & End-of-Life (20 pts)
INSERT INTO scoring_criteria (category_id, criteria_name, max_points, sort_order) VALUES
(1, 'Product take-back program with public reporting', 5, 1),
(1, 'Repair services or lifetime warranty', 4, 2),
(1, 'Refill/reuse system (not just recyclable)', 4, 3),
(1, 'Textile/material recycling program', 4, 4),
(1, 'Design for disassembly', 3, 5);

-- Category B: Full Transparency & Data (20 pts)
INSERT INTO scoring_criteria (category_id, criteria_name, max_points, sort_order) VALUES
(2, 'Published LCA (ISO 14040/14044)', 6, 1),
(2, 'Annual sustainability report with metrics', 5, 2),
(2, 'Scope 3 emissions measured & disclosed', 5, 3),
(2, 'Public supplier list with locations', 2, 4),
(2, 'Third-party audited data', 2, 5);

-- Category C: Third-Party Certifications (15 pts)
INSERT INTO scoring_criteria (category_id, criteria_name, max_points, sort_order) VALUES
(3, 'Premium (C2C Gold/Platinum, B Corp 100+)', 6, 1),
(3, 'Strong (B Corp, Climate Neutral, C2C Silver)', 4, 2),
(3, 'Industry (GOTS, Fair Trade, 1% Planet)', 3, 3),
(3, 'Basic (USDA Organic, FSC, Leaping Bunny)', 2, 4);

-- Category D: Measurable Impact Claims (15 pts)
INSERT INTO scoring_criteria (category_id, criteria_name, max_points, sort_order) VALUES
(4, 'Specific percentages (not "eco-friendly")', 4, 1),
(4, 'Carbon reduction targets with baseline', 4, 2),
(4, 'Quantified progress with public tracking', 3, 3),
(4, 'Material composition transparency', 2, 4),
(4, 'No vague terms without definition', 2, 5);

-- Category E: Business Model Integrity (15 pts)
INSERT INTO scoring_criteria (category_id, criteria_name, max_points, sort_order) VALUES
(5, 'Low production volume (limited releases)', 5, 1),
(5, 'Company-wide practices (not one collection)', 4, 2),
(5, 'Durable/timeless design (years not seasons)', 3, 3),
(5, 'No fast fashion (max 4-6 collections/year)', 2, 4),
(5, 'Encourages buying less', 1, 5);

-- Category F: Social Responsibility (10 pts)
INSERT INTO scoring_criteria (category_id, criteria_name, max_points, sort_order) VALUES
(6, 'Living wage certification', 3, 1),
(6, 'Third-party factory audits', 3, 2),
(6, 'Worker safety certifications', 2, 3),
(6, 'Supply chain transparency (beyond tier 1)', 2, 4);

-- Category G: Carbon & Climate Action (5 pts)
INSERT INTO scoring_criteria (category_id, criteria_name, max_points, sort_order) VALUES
(7, 'Carbon neutral/net zero with verified offsets', 2, 1),
(7, 'Renewable energy in operations (% specified)', 2, 2),
(7, 'Active carbon reduction (not just offsetting)', 1, 3);

-- ============================================
-- SEED DATA: Certifications Reference
-- ============================================

INSERT INTO certifications (certification_name, certification_level, point_value, description) VALUES
('Cradle to Cradle Platinum', 'Premium', 6, 'Highest C2C certification level'),
('Cradle to Cradle Gold', 'Premium', 6, 'Second highest C2C certification'),
('B Corp 100+', 'Premium', 6, 'B Corp with score 100 or above'),
('B Corporation', 'Strong', 4, 'Verified social/environmental performance'),
('Climate Neutral Certified', 'Strong', 4, 'Measures, reduces, and offsets all carbon emissions'),
('Cradle to Cradle Silver', 'Strong', 4, 'Mid-tier C2C certification'),
('Cradle to Cradle Bronze', 'Strong', 4, 'Entry-level C2C certification'),
('GOTS', 'Industry', 3, 'Global Organic Textile Standard'),
('Fair Trade Certified', 'Industry', 3, 'Fair wages and safe conditions'),
('1% for the Planet', 'Industry', 3, 'Donates 1% of sales to environmental causes'),
('USDA Organic', 'Basic', 2, 'Organic agricultural standards'),
('FSC', 'Basic', 2, 'Forest Stewardship Council certification'),
('Leaping Bunny', 'Basic', 2, 'Cruelty-free certification'),
('EPA Safer Choice', 'Basic', 2, 'EPA verified safer chemical products'),
('EWG Verified', 'Basic', 2, 'Environmental Working Group verified');

-- ============================================
-- SEED DATA: Industry Categories
-- ============================================

INSERT INTO industry_categories (industry_name, description) VALUES
('Cleaning Products', 'Household and commercial cleaning supplies'),
('Fashion & Apparel', 'Clothing, footwear, and accessories'),
('Beauty & Personal Care', 'Cosmetics, skincare, haircare'),
('Food & Beverage', 'Food products and drinks'),
('Home & Furniture', 'Furniture, decor, home goods'),
('Electronics', 'Consumer electronics and appliances'),
('Packaging', 'Packaging materials and solutions'),
('Other', 'Other product categories');

-- ============================================
-- HELPFUL VIEWS
-- ============================================

-- View: Brand summary with latest assessment
CREATE VIEW brand_summary AS
SELECT 
    b.brand_id,
    b.brand_name,
    ic.industry_name,
    ba.assessment_date,
    ba.total_score,
    ba.tier_ranking,
    b.website
FROM brands b
LEFT JOIN industry_categories ic ON b.industry_id = ic.industry_id
LEFT JOIN brand_assessments ba ON b.brand_id = ba.brand_id
WHERE ba.assessment_date = (
    SELECT MAX(assessment_date) 
    FROM brand_assessments 
    WHERE brand_id = b.brand_id
) OR ba.assessment_date IS NULL;

-- View: Category scores for each assessment
CREATE VIEW assessment_category_scores AS
SELECT 
    ba.assessment_id,
    b.brand_name,
    ba.assessment_date,
    sc.category_code,
    sc.category_name,
    sc.max_points AS category_max,
    COALESCE(SUM(ascore.score), 0) AS category_score
FROM brand_assessments ba
JOIN brands b ON ba.brand_id = b.brand_id
CROSS JOIN scoring_categories sc
LEFT JOIN scoring_criteria crit ON sc.category_id = crit.category_id
LEFT JOIN assessment_scores ascore ON ba.assessment_id = ascore.assessment_id 
    AND crit.criteria_id = ascore.criteria_id
GROUP BY ba.assessment_id, b.brand_name, ba.assessment_date, 
         sc.category_code, sc.category_name, sc.max_points
ORDER BY ba.assessment_id, sc.sort_order;

-- View: Brands by tier
CREATE VIEW brands_by_tier AS
SELECT 
    tier_ranking,
    COUNT(*) as brand_count,
    ROUND(AVG(total_score), 1) as avg_score
FROM brand_assessments
WHERE assessment_date = (
    SELECT MAX(assessment_date) 
    FROM brand_assessments ba2 
    WHERE ba2.brand_id = brand_assessments.brand_id
)
GROUP BY tier_ranking
ORDER BY 
    CASE tier_ranking
        WHEN 'TIER 1: REGENERATIVE LEADER' THEN 1
        WHEN 'TIER 2: CERTIFIED SUSTAINABLE' THEN 2
        WHEN 'TIER 3: MAKING PROGRESS' THEN 3
        WHEN 'TIER 4: GREENWASHING RISK' THEN 4
    END;

-- ============================================
-- HELPER FUNCTION: Calculate Tier from Score
-- ============================================

CREATE OR REPLACE FUNCTION get_tier_ranking(score INTEGER)
RETURNS VARCHAR(50) AS $$
BEGIN
    IF score >= 85 THEN
        RETURN 'TIER 1: REGENERATIVE LEADER';
    ELSIF score >= 65 THEN
        RETURN 'TIER 2: CERTIFIED SUSTAINABLE';
    ELSIF score >= 40 THEN
        RETURN 'TIER 3: MAKING PROGRESS';
    ELSE
        RETURN 'TIER 4: GREENWASHING RISK';
    END IF;
END;
$$ LANGUAGE plpgsql;

-- ============================================
-- SAMPLE DATA: Blueland (from your scorecard)
-- ============================================

-- Insert Blueland brand
INSERT INTO brands (brand_name, industry_id, website, year_founded)
VALUES ('Blueland', 1, 'https://www.blueland.com', 2019);

-- Insert Blueland assessment
INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking, key_strengths, key_gaps, recommendation)
VALUES (
    1,
    '2024-12-30',
    69,
    'TIER 2: CERTIFIED SUSTAINABLE',
    '• Exceptional certifications: B Corp 110, Climate Neutral, C2C Platinum Material Health
• True circular business model: reusable forever bottles + refill tablets
• Company-wide commitment (not one green collection)
• Strong specific metrics: 1B+ bottles diverted, 94% plant-based, 40% shipping reduction
• Third-party factory audits required (BSCI/SMETA)
• 100% microplastic-free formulas',
    '• No published Life Cycle Assessment (ISO standards)
• No comprehensive annual sustainability report
• No public supplier list with factory locations
• No product take-back/recycling program (only refills)
• No repair service or lifetime warranty
• Limited detail on Scope 3 emissions data
• No living wage certification for workers
• Heavy reliance on carbon offsets vs active reduction',
    'Blueland scores solidly in TIER 2 (Certified Sustainable). Their circular refill model is genuinely innovative and their certifications are robust. However, gaps in transparency (no LCA, no supplier list, no detailed sustainability report) prevent them from reaching TIER 1.'
);

-- Insert Blueland's individual scores
-- Category A: Circular Economy
INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes) VALUES
(1, 1, 5, 'Forever bottles + refill tablet system; 1B+ bottles diverted from waste'),
(1, 2, 0, 'No formal repair/warranty program identified'),
(1, 3, 4, 'Core business model: reusable bottles + dissolvable tablet refills'),
(1, 4, 0, 'No product recycling/take-back program found'),
(1, 5, 2, 'Simple bottle design, but no documented disassembly features');

-- Category B: Transparency
INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes) VALUES
(1, 6, 0, 'No public LCA (ISO 14040/14044) found'),
(1, 7, 3, 'Mission page with metrics but no comprehensive annual report'),
(1, 8, 3, 'Climate Neutral cert includes Scope 3; specific data not publicly detailed'),
(1, 9, 0, 'No public supplier list found; only mentions BSCI/SMETA audits required'),
(1, 10, 2, 'B Corp (110 score) & Climate Neutral certified = third-party verification');

-- Category C: Certifications
INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes) VALUES
(1, 11, 6, 'B Corp score 110 (2024); Cradle to Cradle Platinum Material Health Certificate'),
(1, 12, 4, 'Climate Neutral Certified since 2020'),
(1, 13, 3, 'Leaping Bunny, EPA Safer Choice, USDA BioPreferred, EWG Verified'),
(1, 14, 0, 'N/A - already at max points');

-- Category D: Impact Claims
INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes) VALUES
(1, 15, 4, '94% plant-based ingredients; 40% shipping emission reduction; 100% microplastic-free'),
(1, 16, 3, 'Carbon neutral via offsets; emission measurement but limited public reduction targets'),
(1, 17, 3, '1B+ bottles diverted; B Corp score increased 12 points (2023→2024: 98→110)'),
(1, 18, 2, 'Full ingredient lists on website; 94% plant-based disclosed'),
(1, 19, 2, 'Uses specific certifications and percentages; avoids generic "eco" claims');

-- Category E: Business Model
INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes) VALUES
(1, 20, 5, 'Limited product line (9 core products); focused on refills not overproduction'),
(1, 21, 4, '100% of products follow refill model; no conventional plastic products'),
(1, 22, 3, 'Forever bottles designed for long-term reuse; minimalist timeless aesthetic'),
(1, 23, 2, 'Cleaning products not fashion; steady product line without rapid releases'),
(1, 24, 1, 'Refill model inherently reduces consumption vs traditional cleaners');

-- Category F: Social Responsibility
INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes) VALUES
(1, 25, 0, 'No living wage certification found'),
(1, 26, 3, 'Requires BSCI/SMETA audits for all manufacturers; UN Global Compact self-audit'),
(1, 27, 0, 'BSCI/SMETA covers some safety but no separate safety certification found'),
(1, 28, 1, 'Bottles from China, tablets USA disclosed; but no detailed supplier list');

-- Category G: Carbon & Climate
INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes) VALUES
(1, 29, 2, 'Climate Neutral Certified; offsets via Rimba Raya & Southern Plains Land Trust'),
(1, 30, 1, 'Not clearly disclosed; Climate Neutral includes but not specifically detailed'),
(1, 31, 1, '40% shipping emission reduction via tablet format; but relies heavily on offsets');

-- Insert Blueland's certifications
INSERT INTO brand_certifications (brand_id, certification_id, year_certified, certification_score) VALUES
(1, 3, 2024, '110'),  -- B Corp 100+
(1, 5, 2020, NULL),   -- Climate Neutral
(1, 1, 2024, 'Platinum Material Health'),  -- C2C Platinum
(1, 13, NULL, NULL),  -- Leaping Bunny
(1, 14, NULL, NULL),  -- EPA Safer Choice
(1, 15, NULL, NULL);  -- EWG Verified

-- ============================================
-- USEFUL QUERIES (examples)
-- ============================================

-- Get all brands sorted by score
-- SELECT * FROM brand_summary ORDER BY total_score DESC;

-- Get category breakdown for a brand
-- SELECT * FROM assessment_category_scores WHERE brand_name = 'Blueland';

-- Find all Tier 1 brands
-- SELECT * FROM brand_summary WHERE tier_ranking = 'TIER 1: REGENERATIVE LEADER';

-- Compare brands in same industry
-- SELECT * FROM brand_summary WHERE industry_name = 'Cleaning Products' ORDER BY total_score DESC;
