-- ============================================
-- AUTO-GENERATED BRAND IMPORTS
-- Generated: 2026-01-27 22:56:29
-- Total brands: 17
-- ============================================
--
-- Run this file after your main schema is set up:
--   psql sustainability_ratings < brand_imports.sql
--

-- ========== BLUELAND ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Blueland', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Blueland');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Blueland'),
    '2026-01-27',
    87,
    '🌟 TIER 1: REGENERATIVE LEADERS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Blueland' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Blueland' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 5, 'Forever bottles program, E-waste neutral'),
    (2, 4, 'Lifetime warranty on bottles'),
    (3, 4, 'Core refill tablet system'),
    (4, 3, 'Waste prevention focus'),
    (5, 3, 'Simple reusable design'),
    (6, 5, 'C2C Platinum requires comprehensive LCA'),
    (7, 5, 'B Corp requires annual impact reporting'),
    (8, 5, 'Climate Neutral requires full Scope 3'),
    (9, 2, 'Public supplier information'),
    (10, 2, 'Multiple third-party audits (B Corp, C2C, Climate Neutral)'),
    (11, 6, 'B Corp 110 + C2C Platinum'),
    (12, 0, 'Already counted in premium'),
    (13, 0, 'Already counted'),
    (14, 0, 'Already counted'),
    (15, 4, '1B+ bottles diverted, 100% microplastic-free'),
    (16, 4, 'Climate Neutral certified with targets'),
    (17, 3, 'Public tracking of bottles diverted'),
    (18, 2, 'Full material composition disclosed'),
    (19, 2, 'All claims specific and measurable'),
    (20, 4, 'Focused product line'),
    (21, 4, 'All products sustainable'),
    (22, 3, 'Forever bottles for years of use'),
    (23, 2, 'N/A - not fashion'),
    (24, 1, 'Refill model encourages less'),
    (25, 2, 'B Corp fair wage standards'),
    (26, 3, 'B Corp third-party audits'),
    (27, 2, 'EPA Safer Choice'),
    (28, 2, 'Supply chain transparency through C2C'),
    (29, 2, 'Climate Neutral certified'),
    (30, 2, 'Part of C2C Platinum'),
    (31, 1, 'Active reduction beyond offsets')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Blueland' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== ECOS ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'ECOS', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'ECOS');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'ECOS'),
    '2026-01-27',
    67,
    '✓ TIER 2: CERTIFIED SUSTAINABLE'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'ECOS' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'ECOS' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 2, 'Zero waste facility'),
    (2, 0, 'No warranty program'),
    (3, 2, 'Some refill options'),
    (4, 4, 'TRUE Platinum Zero Waste'),
    (5, 2, 'Recyclable packaging'),
    (6, 4, 'Carbon/water neutral requires measurement'),
    (7, 5, 'B Corp reporting'),
    (8, 5, 'Scope 3 for carbon neutral'),
    (9, 1, 'Limited supplier info'),
    (10, 2, 'B Corp + TRUE audits'),
    (11, 0, 'B Corp standard level'),
    (12, 4, 'B Corp + EPA Safer Choice'),
    (13, 0, ''),
    (14, 0, ''),
    (15, 4, 'Carbon/water neutral - specific'),
    (16, 3, 'Neutrality targets'),
    (17, 3, 'Public carbon/water tracking'),
    (18, 2, 'EPA Safer Choice transparency'),
    (19, 2, 'Specific claims'),
    (20, 2, 'Broad line'),
    (21, 4, 'All EPA Safer Choice'),
    (22, 2, 'Concentrated options'),
    (23, 2, ''),
    (24, 0, 'Standard model'),
    (25, 2, 'B Corp standards'),
    (26, 2, 'B Corp audits'),
    (27, 2, 'EPA Safer Choice'),
    (28, 1, 'Limited disclosure'),
    (29, 2, 'Carbon neutral since 2013'),
    (30, 2, '100% renewable energy'),
    (31, 1, 'Active reduction')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'ECOS' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== PLAINE PRODUCTS ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Plaine Products', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Plaine Products');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Plaine Products'),
    '2026-01-27',
    70,
    '✓ TIER 2: CERTIFIED SUSTAINABLE'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Plaine Products' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Plaine Products' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 5, 'Circular bottle return model'),
    (2, 3, 'Durable aluminum bottles'),
    (3, 4, 'Core refill business'),
    (4, 3, 'Aluminum infinitely recyclable'),
    (5, 3, 'Simple reusable design'),
    (6, 2, 'Limited public LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 2, 'Limited Scope 3'),
    (9, 1, 'Limited supplier info'),
    (10, 2, 'B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp certified'),
    (13, 3, '1% for the Planet'),
    (14, 0, ''),
    (15, 3, 'Circular model specific'),
    (16, 2, 'Limited carbon targets'),
    (17, 2, 'Some tracking'),
    (18, 2, 'Aluminum transparency'),
    (19, 2, 'Specific about model'),
    (20, 3, 'Focused line'),
    (21, 4, 'All circular'),
    (22, 3, 'Bottles indefinite lifespan'),
    (23, 2, ''),
    (24, 1, 'Refill reduces buying'),
    (25, 2, 'B Corp wages'),
    (26, 2, 'B Corp audits'),
    (27, 2, 'Safe practices'),
    (28, 1, 'Limited'),
    (29, 0, 'Not certified'),
    (30, 1, 'Some renewable'),
    (31, 1, 'Circular reduces impact')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Plaine Products' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== PRESERVE ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Preserve', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Preserve');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Preserve'),
    '2026-01-27',
    65,
    '✓ TIER 2: CERTIFIED SUSTAINABLE'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Preserve' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Preserve' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 5, 'Toothbrush Takeback, Gimme 5'),
    (2, 2, 'Durable design'),
    (3, 2, 'Replacement heads'),
    (4, 4, '100% recycled plastic'),
    (5, 3, 'Designed for recycling'),
    (6, 2, 'Limited LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 2, 'Limited emissions'),
    (9, 1, 'Limited suppliers'),
    (10, 2, 'B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp certified'),
    (13, 0, ''),
    (14, 0, ''),
    (15, 3, '100% recycled - specific'),
    (16, 2, 'Takeback goals'),
    (17, 2, 'Some tracking'),
    (18, 2, 'Recycled plastic clear'),
    (19, 2, 'Specific materials'),
    (20, 3, 'Focused line'),
    (21, 4, 'All recycled materials'),
    (22, 3, 'Designed for longevity'),
    (23, 2, ''),
    (24, 1, 'Durable reduces buying'),
    (25, 2, 'B Corp standards'),
    (26, 2, 'B Corp audits'),
    (27, 2, 'Safe practices'),
    (28, 1, 'Limited'),
    (29, 0, 'Not certified'),
    (30, 1, 'Some renewable'),
    (31, 1, 'Recycled materials reduce impact')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Preserve' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== DR. BRONNER'S ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Dr. Bronner''s', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Dr. Bronner''s');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Dr. Bronner''s'),
    '2026-01-27',
    60,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Dr. Bronner''s' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Dr. Bronner''s' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 0, 'No takeback'),
    (2, 0, 'N/A for liquids'),
    (3, 2, 'Some refill'),
    (4, 2, 'Recyclable packaging'),
    (5, 0, ''),
    (6, 3, 'Some environmental data'),
    (7, 5, 'B Corp reporting'),
    (8, 3, 'Partial Scope 3'),
    (9, 2, 'Fair Trade transparency'),
    (10, 2, 'Fair Trade + B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp'),
    (13, 3, 'Fair Trade + USDA Organic'),
    (14, 0, ''),
    (15, 3, 'Fair Trade % disclosed'),
    (16, 2, 'Some targets'),
    (17, 2, 'Limited tracking'),
    (18, 2, 'Organic transparency'),
    (19, 2, 'Specific claims'),
    (20, 2, 'Moderate line'),
    (21, 4, 'All organic/fair trade'),
    (22, 2, 'Concentrated'),
    (23, 2, ''),
    (24, 1, 'Concentrated lasts'),
    (25, 3, 'Fair Trade + employee ownership'),
    (26, 3, 'Fair Trade audits'),
    (27, 2, 'Safe practices'),
    (28, 2, 'Fair Trade transparency'),
    (29, 0, 'Not certified'),
    (30, 1, 'Some renewable'),
    (31, 1, 'Reduction efforts')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Dr. Bronner''s' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== MELIORA ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Meliora', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Meliora');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Meliora'),
    '2026-01-27',
    61,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Meliora' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Meliora' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 0, 'No takeback'),
    (2, 0, ''),
    (3, 4, 'Core refill program'),
    (4, 4, 'Compostable packaging'),
    (5, 2, 'Simple design'),
    (6, 2, 'Limited LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 2, 'Limited Scope 3'),
    (9, 1, 'Limited suppliers'),
    (10, 2, 'B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp + MADE SAFE'),
    (13, 3, '1% for the Planet'),
    (14, 0, ''),
    (15, 3, 'EWG A-rating specific'),
    (16, 2, 'Limited targets'),
    (17, 2, 'Some tracking'),
    (18, 2, 'MADE SAFE transparency'),
    (19, 2, 'Specific'),
    (20, 3, 'Focused line'),
    (21, 4, 'All MADE SAFE'),
    (22, 2, 'Concentrated'),
    (23, 2, ''),
    (24, 1, 'Refill model'),
    (25, 2, 'B Corp standards'),
    (26, 2, 'B Corp audits'),
    (27, 2, 'MADE SAFE'),
    (28, 1, 'Limited'),
    (29, 0, 'Not certified'),
    (30, 1, 'Some efforts'),
    (31, 1, 'Active reduction')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Meliora' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== SEVENTH GENERATION ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Seventh Generation', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Seventh Generation');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Seventh Generation'),
    '2026-01-27',
    58,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Seventh Generation' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Seventh Generation' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 0, 'No program'),
    (2, 0, ''),
    (3, 1, 'Limited refill'),
    (4, 3, 'Recyclable focus'),
    (5, 2, 'Recyclable design'),
    (6, 4, 'Climate Fingerprints suggests LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 3, 'Climate Fingerprints'),
    (9, 1, 'Limited suppliers'),
    (10, 2, 'B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp + EPA Safer Choice'),
    (13, 0, ''),
    (14, 2, 'USDA Biobased'),
    (15, 3, 'USDA Biobased %'),
    (16, 3, 'Climate targets'),
    (17, 2, 'Some tracking'),
    (18, 2, 'Plant-based clear'),
    (19, 2, 'Specific'),
    (20, 2, 'Large line'),
    (21, 4, 'All certified'),
    (22, 2, 'Standard'),
    (23, 2, ''),
    (24, 0, 'Standard model'),
    (25, 2, 'B Corp'),
    (26, 2, 'B Corp audits'),
    (27, 2, 'EPA Safer Choice'),
    (28, 1, 'Limited'),
    (29, 0, 'Not certified'),
    (30, 1, 'Some renewable'),
    (31, 1, 'Climate framework')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Seventh Generation' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== GROVE COLLABORATIVE ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Grove Collaborative', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Grove Collaborative');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Grove Collaborative'),
    '2026-01-27',
    58,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Grove Collaborative' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Grove Collaborative' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 3, 'Marketplace programs'),
    (2, 0, ''),
    (3, 3, 'Refillable products'),
    (4, 3, 'Plastic Neutral'),
    (5, 1, 'Varies by product'),
    (6, 2, 'Limited marketplace LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 5, 'Climate Neutral Scope 3'),
    (9, 1, 'Marketplace limits'),
    (10, 2, 'B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp + Climate Neutral + Plastic Neutral'),
    (13, 0, ''),
    (14, 0, ''),
    (15, 3, 'Plastic-free 2025 specific'),
    (16, 3, 'Clear 2025 target'),
    (17, 2, 'Some tracking'),
    (18, 1, 'Varies'),
    (19, 2, 'Generally specific'),
    (20, 1, 'Large marketplace'),
    (21, 3, 'Curated sustainable'),
    (22, 2, 'Varies'),
    (23, 2, ''),
    (24, 0, 'Marketplace model'),
    (25, 2, 'B Corp standards'),
    (26, 2, 'B Corp audits'),
    (27, 1, 'Varies by brand'),
    (28, 1, 'Marketplace limits'),
    (29, 2, 'Climate Neutral'),
    (30, 1, 'Some efforts'),
    (31, 1, 'Active reduction')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Grove Collaborative' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== DROPPS ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Dropps', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Dropps');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Dropps'),
    '2026-01-27',
    54,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Dropps' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Dropps' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 0, 'No program'),
    (2, 0, ''),
    (3, 1, 'Subscription not refill'),
    (4, 3, 'FSC recyclable'),
    (5, 2, 'Simple packaging'),
    (6, 2, 'Limited LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 3, 'Carbon-neutral shipping'),
    (9, 1, 'Limited'),
    (10, 2, 'B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp + EPA Safer Choice'),
    (13, 0, ''),
    (14, 0, ''),
    (15, 3, 'Plant-based, carbon-neutral shipping'),
    (16, 2, 'Shipping neutrality'),
    (17, 2, 'Limited'),
    (18, 2, 'Plant-based clear'),
    (19, 2, 'Specific'),
    (20, 2, 'Moderate line'),
    (21, 4, 'All certified'),
    (22, 2, 'Concentrated pods'),
    (23, 2, ''),
    (24, 0, 'Subscription model'),
    (25, 2, 'B Corp'),
    (26, 2, 'B Corp audits'),
    (27, 2, 'EPA Safer Choice'),
    (28, 1, 'Limited'),
    (29, 1, 'Shipping only'),
    (30, 1, 'Some efforts'),
    (31, 1, 'Active efforts')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Dropps' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== METHOD ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Method', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Method');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Method'),
    '2026-01-27',
    47,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Method' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Method' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 0, 'No program'),
    (2, 0, ''),
    (3, 1, 'Limited refill'),
    (4, 2, 'Recyclable bottles'),
    (5, 1, 'Standard bottles'),
    (6, 2, 'Limited LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 2, 'Limited Scope 3'),
    (9, 1, 'Limited'),
    (10, 2, 'B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp'),
    (13, 0, ''),
    (14, 0, ''),
    (15, 2, 'Plant-based claims'),
    (16, 2, 'Limited targets'),
    (17, 1, 'Limited'),
    (18, 2, 'Plant-based clear'),
    (19, 2, 'Specific'),
    (20, 2, 'Moderate line'),
    (21, 3, 'Most plant-based'),
    (22, 2, 'Standard'),
    (23, 2, ''),
    (24, 0, 'Standard model'),
    (25, 2, 'B Corp'),
    (26, 2, 'B Corp audits'),
    (27, 2, 'Cruelty-free'),
    (28, 1, 'Limited'),
    (29, 0, 'Not certified'),
    (30, 1, 'Some efforts'),
    (31, 1, 'Plant-based reduces')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Method' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== REBEL GREEN ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Rebel Green', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Rebel Green');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Rebel Green'),
    '2026-01-27',
    54,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Rebel Green' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Rebel Green' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 0, 'No program'),
    (2, 0, ''),
    (3, 1, 'Limited refill'),
    (4, 3, 'Bamboo, recyclable'),
    (5, 2, 'Simple design'),
    (6, 2, 'Limited LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 2, 'Limited'),
    (9, 1, 'Limited'),
    (10, 2, 'B Corp + USDA audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp + USDA Organic'),
    (13, 0, ''),
    (14, 2, 'Organic'),
    (15, 3, 'USDA Organic, tree-free bamboo'),
    (16, 2, 'Limited targets'),
    (17, 2, 'Some tracking'),
    (18, 2, 'Organic transparency'),
    (19, 2, 'Specific'),
    (20, 2, 'Moderate line'),
    (21, 4, 'All organic'),
    (22, 2, 'Standard'),
    (23, 2, ''),
    (24, 0, 'Standard model'),
    (25, 2, 'B Corp'),
    (26, 2, 'B Corp audits'),
    (27, 2, 'Organic cert'),
    (28, 1, 'Limited'),
    (29, 0, 'Not certified'),
    (30, 1, 'Some efforts'),
    (31, 1, 'Bamboo reduces deforestation')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Rebel Green' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== SOAPBOX ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Soapbox', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Soapbox');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Soapbox'),
    '2026-01-27',
    47,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Soapbox' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Soapbox' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 0, 'No program'),
    (2, 0, ''),
    (3, 1, 'Limited refill'),
    (4, 2, 'Recyclable'),
    (5, 1, 'Standard bottles'),
    (6, 1, 'Limited LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 2, 'Limited'),
    (9, 1, 'Limited'),
    (10, 2, 'B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp'),
    (13, 0, ''),
    (14, 0, ''),
    (15, 3, 'Hope Code donation tracking'),
    (16, 2, 'Social targets'),
    (17, 3, 'Hope Code tracking'),
    (18, 1, 'Limited material'),
    (19, 2, 'Specific donations'),
    (20, 2, 'Moderate line'),
    (21, 3, 'All donate'),
    (22, 2, 'Standard'),
    (23, 2, ''),
    (24, 0, 'Standard model'),
    (25, 2, 'B Corp'),
    (26, 2, 'B Corp audits'),
    (27, 2, 'Safe practices'),
    (28, 1, 'Limited'),
    (29, 0, 'Not certified'),
    (30, 1, 'Some efforts'),
    (31, 0, 'No specific reduction')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Soapbox' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== EARTHHERO ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'EarthHero', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'EarthHero');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'EarthHero'),
    '2026-01-27',
    60,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'EarthHero' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'EarthHero' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 1, 'Marketplace varies'),
    (2, 0, 'Varies'),
    (3, 2, 'Some refillable'),
    (4, 3, 'Plastic-free shipping'),
    (5, 1, 'Varies'),
    (6, 2, 'Limited marketplace LCA'),
    (7, 5, 'B Corp reporting'),
    (8, 5, 'Carbon Neutral Scope 3'),
    (9, 1, 'Marketplace'),
    (10, 2, 'B Corp audits'),
    (11, 0, 'B Corp standard'),
    (12, 4, 'B Corp + Carbon Neutral'),
    (13, 3, '1% for the Planet'),
    (14, 0, ''),
    (15, 3, 'Plastic-free shipping'),
    (16, 3, 'Carbon neutral'),
    (17, 2, 'Some tracking'),
    (18, 1, 'Varies'),
    (19, 2, 'Specific'),
    (20, 2, 'Curated marketplace'),
    (21, 3, 'All vetted'),
    (22, 2, 'Varies'),
    (23, 2, ''),
    (24, 1, 'Curated'),
    (25, 2, 'B Corp'),
    (26, 2, 'B Corp audits'),
    (27, 1, 'Varies'),
    (28, 1, 'Marketplace limits'),
    (29, 2, 'Carbon Neutral'),
    (30, 1, 'Some efforts'),
    (31, 1, 'Active reduction')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'EarthHero' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== ZERO WASTE STORE ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Zero Waste Store', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Zero Waste Store');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Zero Waste Store'),
    '2026-01-27',
    56,
    '⚠ TIER 3: MAKING PROGRESS'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Zero Waste Store' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Zero Waste Store' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 2, 'Zero waste focus'),
    (2, 0, 'Limited info'),
    (3, 4, 'Refill focus'),
    (4, 4, 'Zero waste mission'),
    (5, 2, 'Simple packaging'),
    (6, 1, 'Limited LCA'),
    (7, 2, 'Limited reporting'),
    (8, 4, 'Carbon Neutral Scope 3'),
    (9, 1, 'Limited'),
    (10, 1, 'Limited audits'),
    (11, 0, 'No premium'),
    (12, 0, 'No strong'),
    (13, 3, '1% Planet + Carbon Neutral'),
    (14, 0, ''),
    (15, 3, 'Plastic-free, zero waste'),
    (16, 3, 'Zero waste target'),
    (17, 2, 'Some tracking'),
    (18, 2, 'Material transparency'),
    (19, 2, 'Specific'),
    (20, 3, 'Curated'),
    (21, 4, 'All zero waste'),
    (22, 2, 'Varies'),
    (23, 2, ''),
    (24, 1, 'Zero waste encourages less'),
    (25, 1, 'Limited'),
    (26, 1, 'Limited'),
    (27, 1, 'Limited'),
    (28, 1, 'Limited'),
    (29, 2, 'Carbon Neutral'),
    (30, 1, 'Some efforts'),
    (31, 1, 'Active reduction')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Zero Waste Store' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== BRANCH BASICS ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Branch Basics', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Branch Basics');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Branch Basics'),
    '2026-01-27',
    27,
    '✗ TIER 4: GREENWASHING RISK'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Branch Basics' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Branch Basics' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 0, 'No program'),
    (2, 0, ''),
    (3, 3, 'Concentrate refill'),
    (4, 2, 'Recyclable'),
    (5, 2, 'Simple'),
    (6, 0, 'No LCA'),
    (7, 0, 'No reporting'),
    (8, 0, 'No Scope 3'),
    (9, 0, 'No suppliers'),
    (10, 0, 'No audits'),
    (11, 0, 'No certs'),
    (12, 0, 'No certs'),
    (13, 0, 'No certs'),
    (14, 0, 'No certs'),
    (15, 2, 'Non-toxic somewhat specific'),
    (16, 1, 'Limited'),
    (17, 0, 'No tracking'),
    (18, 1, 'Limited'),
    (19, 1, 'Some vague'),
    (20, 4, 'Very focused - one concentrate'),
    (21, 4, 'All non-toxic'),
    (22, 3, 'Concentrated lasts'),
    (23, 2, ''),
    (24, 1, 'Concentrate reduces'),
    (25, 0, 'No info'),
    (26, 0, 'No audits'),
    (27, 1, 'Non-toxic claim'),
    (28, 0, 'No transparency'),
    (29, 0, 'Not certified'),
    (30, 0, 'No info'),
    (31, 0, 'No specific efforts')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Branch Basics' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== COMMON GOOD ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'Common Good', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'Common Good');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'Common Good'),
    '2026-01-27',
    39,
    '✗ TIER 4: GREENWASHING RISK'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'Common Good' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'Common Good' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 3, 'Refill station model'),
    (2, 0, ''),
    (3, 4, 'Core refill model'),
    (4, 2, 'Encourages reuse'),
    (5, 2, 'Simple bottles'),
    (6, 0, 'No LCA'),
    (7, 0, 'No reporting'),
    (8, 0, 'No Scope 3'),
    (9, 1, 'Limited'),
    (10, 1, 'Leaping Bunny only'),
    (11, 0, 'No premium'),
    (12, 0, 'No strong'),
    (13, 0, 'No industry'),
    (14, 2, 'Leaping Bunny'),
    (15, 2, 'Non-GMO specific'),
    (16, 1, 'Limited'),
    (17, 1, 'Limited'),
    (18, 2, 'Non-GMO clear'),
    (19, 2, 'Specific'),
    (20, 3, 'Focused'),
    (21, 4, 'All refillable'),
    (22, 2, 'Reusable bottles'),
    (23, 2, ''),
    (24, 1, 'Refill model'),
    (25, 0, 'No info'),
    (26, 1, 'Leaping Bunny'),
    (27, 2, 'Cruelty-free'),
    (28, 0, 'Limited'),
    (29, 0, 'Not certified'),
    (30, 0, 'No info'),
    (31, 1, 'Refill reduces')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'Common Good' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);
-- ========== NO TOX LIFE ==========

INSERT INTO brands (brand_name, industry_id)
SELECT 'No Tox Life', 1
WHERE NOT EXISTS (SELECT 1 FROM brands WHERE brand_name = 'No Tox Life');

INSERT INTO brand_assessments (brand_id, assessment_date, total_score, tier_ranking)
SELECT 
    (SELECT brand_id FROM brands WHERE brand_name = 'No Tox Life'),
    '2026-01-27',
    29,
    '✗ TIER 4: GREENWASHING RISK'
WHERE NOT EXISTS (
    SELECT 1 FROM brand_assessments ba
    JOIN brands b ON ba.brand_id = b.brand_id
    WHERE b.brand_name = 'No Tox Life' AND ba.assessment_date = '2026-01-27'
);

INSERT INTO assessment_scores (assessment_id, criteria_id, score, evidence_notes)
SELECT 
    (SELECT ba.assessment_id FROM brand_assessments ba 
     JOIN brands b ON ba.brand_id = b.brand_id 
     WHERE b.brand_name = 'No Tox Life' 
     ORDER BY ba.assessment_date DESC LIMIT 1),
    v.criteria_id,
    v.score,
    v.evidence
FROM (VALUES
    (1, 0, 'No program'),
    (2, 0, ''),
    (3, 0, 'Bar format no refill'),
    (4, 4, 'Plastic-free packaging'),
    (5, 3, 'Minimal packaging'),
    (6, 0, 'No LCA'),
    (7, 0, 'No reporting'),
    (8, 0, 'No Scope 3'),
    (9, 0, 'No info'),
    (10, 0, 'No audits'),
    (11, 0, 'No certs'),
    (12, 0, 'No certs'),
    (13, 0, 'No certs'),
    (14, 0, 'No certs'),
    (15, 3, 'Plastic-free, vegan specific'),
    (16, 1, 'Limited'),
    (17, 0, 'No tracking'),
    (18, 2, 'Vegan clear'),
    (19, 2, 'Specific'),
    (20, 3, 'Focused handmade'),
    (21, 4, 'All plastic-free'),
    (22, 2, 'Bars last well'),
    (23, 2, ''),
    (24, 1, 'Concentrated bars'),
    (25, 0, 'No info'),
    (26, 0, 'No audits'),
    (27, 1, 'Vegan claim'),
    (28, 0, 'Limited'),
    (29, 0, 'Not certified'),
    (30, 0, 'No info'),
    (31, 1, 'Plastic-free reduces')
) AS v(criteria_id, score, evidence)
WHERE NOT EXISTS (
    SELECT 1 FROM assessment_scores ascore
    WHERE ascore.assessment_id = (
        SELECT ba.assessment_id FROM brand_assessments ba 
        JOIN brands b ON ba.brand_id = b.brand_id 
        WHERE b.brand_name = 'No Tox Life' 
        ORDER BY ba.assessment_date DESC LIMIT 1
    )
);