-- Helper CTEs for readability
WITH rel AS (
    SELECT relationship_type_id, type_code
    FROM core.relationship_type
),
ent AS (
    SELECT entity_id, entity_code
    FROM core.entity
)
INSERT INTO core.entity_relationship (
    from_entity_id,
    to_entity_id,
    relationship_type_id,
    valid_from,
    strength_score,
    direction_note,
    metadata
)
SELECT
    f.entity_id,
    t.entity_id,
    r.relationship_type_id,
    DATE '2020-01-01',
    x.strength_score,
    x.direction_note,
    '{}'::jsonb
FROM (
    VALUES
    -- supply chain
    ('IRON_ORE',    'PIG_IRON',       'upstream_of', 0.95, 'Iron ore is a key upstream raw material for pig iron'),
    ('COKING_COAL', 'COKE',           'upstream_of', 0.95, 'Coking coal is upstream of coke'),
    ('COKE',        'PIG_IRON',       'upstream_of', 0.90, 'Coke is a major blast furnace input'),
    ('PIG_IRON',    'CRUDE_STEEL',    'upstream_of', 0.90, 'Pig iron is upstream of crude steel'),
    ('CRUDE_STEEL', 'REBAR',          'upstream_of', 0.95, 'Crude steel is upstream of rebar'),
    ('CRUDE_STEEL', 'HRC',            'upstream_of', 0.95, 'Crude steel is upstream of hot rolled coil'),
    ('SCRAP',       'CRUDE_STEEL',    'upstream_of', 0.70, 'Scrap is an upstream input for EAF steelmaking'),

    -- downstream industries
    ('REBAR',       'REAL_ESTATE',    'consumed_by', 0.90, 'Rebar is heavily consumed by property construction'),
    ('REBAR',       'INFRASTRUCTURE', 'consumed_by', 0.85, 'Rebar is consumed by infrastructure'),
    ('HRC',         'MANUFACTURING',  'consumed_by', 0.90, 'HRC is consumed by manufacturing'),

    -- sector mapping
    ('IRON_ORE',    'BLACK_CHAIN',    'belongs_to', 1.00, 'Belongs to black commodity chain'),
    ('COKING_COAL', 'BLACK_CHAIN',    'belongs_to', 1.00, 'Belongs to black commodity chain'),
    ('COKE',        'BLACK_CHAIN',    'belongs_to', 1.00, 'Belongs to black commodity chain'),
    ('PIG_IRON',    'BLACK_CHAIN',    'belongs_to', 1.00, 'Belongs to black commodity chain'),
    ('CRUDE_STEEL', 'BLACK_CHAIN',    'belongs_to', 1.00, 'Belongs to black commodity chain'),
    ('REBAR',       'BLACK_CHAIN',    'belongs_to', 1.00, 'Belongs to black commodity chain'),
    ('HRC',         'BLACK_CHAIN',    'belongs_to', 1.00, 'Belongs to black commodity chain'),
    ('SCRAP',       'BLACK_CHAIN',    'belongs_to', 1.00, 'Belongs to black commodity chain'),

    -- exchange mapping
    ('IRON_ORE',    'DCE',            'traded_on',   1.00, 'Iron ore futures traded on DCE'),
    ('COKING_COAL', 'DCE',            'traded_on',   1.00, 'Coking coal futures traded on DCE'),
    ('COKE',        'DCE',            'traded_on',   1.00, 'Coke futures traded on DCE'),
    ('REBAR',       'SHFE',           'traded_on',   1.00, 'Rebar futures traded on SHFE'),
    ('HRC',         'SHFE',           'traded_on',   1.00, 'HRC futures traded on SHFE'),

    -- import source mapping
    ('IRON_ORE',    'AUSTRALIA',      'imported_from', 0.95, 'Australia is a major iron ore import source'),
    ('IRON_ORE',    'BRAZIL',         'imported_from', 0.85, 'Brazil is a major iron ore import source'),
    ('COKING_COAL', 'MONGOLIA',       'imported_from', 0.75, 'Mongolia is a major coking coal import source'),

    -- domestic production mapping
    ('COKING_COAL', 'SHANXI',         'produced_in', 0.90, 'Shanxi is a major coking coal production region'),
    ('COKING_COAL', 'INNER_MONGOLIA', 'produced_in', 0.80, 'Inner Mongolia is a major coal production region'),
    ('CRUDE_STEEL', 'TANGSHAN',       'produced_in', 0.70, 'Tangshan is a key steelmaking hub')
) AS x(from_code, to_code, rel_code, strength_score, direction_note)
JOIN ent f ON f.entity_code = x.from_code
JOIN ent t ON t.entity_code = x.to_code
JOIN rel r ON r.type_code = x.rel_code
ON CONFLICT (from_entity_id, to_entity_id, relationship_type_id, valid_from) DO NOTHING;