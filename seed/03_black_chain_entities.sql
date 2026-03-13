-- ========= exchanges =========
INSERT INTO core.entity (
    entity_type_id, entity_code, entity_name_cn, entity_name_en, short_name, description
)
SELECT et.entity_type_id, v.entity_code, v.entity_name_cn, v.entity_name_en, v.short_name, v.description
FROM core.entity_type et
JOIN (
    VALUES
    ('exchange', 'DCE',  '大连商品交易所', 'Dalian Commodity Exchange', '大商所', 'China futures exchange'),
    ('exchange', 'SHFE', '上海期货交易所', 'Shanghai Futures Exchange', '上期所', 'China futures exchange')
) AS v(type_code, entity_code, entity_name_cn, entity_name_en, short_name, description)
ON et.type_code = v.type_code
ON CONFLICT (entity_code) DO NOTHING;

-- ========= commodities =========
INSERT INTO core.entity (
    entity_type_id, entity_code, entity_name_cn, entity_name_en, short_name, description
)
SELECT et.entity_type_id, v.entity_code, v.entity_name_cn, v.entity_name_en, v.short_name, v.description
FROM core.entity_type et
JOIN (
    VALUES
    ('commodity', 'IRON_ORE',     '铁矿石',   'Iron Ore',            '铁矿',   'Key upstream raw material for steelmaking'),
    ('commodity', 'COKING_COAL',  '焦煤',     'Coking Coal',         '焦煤',   'Metallurgical coal used to make coke'),
    ('commodity', 'COKE',         '焦炭',     'Coke',                '焦炭',   'Intermediate product for blast furnace steelmaking'),
    ('commodity', 'PIG_IRON',     '生铁',     'Pig Iron',            '生铁',   'Blast furnace output'),
    ('commodity', 'CRUDE_STEEL',  '粗钢',     'Crude Steel',         '粗钢',   'Intermediate steel product'),
    ('commodity', 'REBAR',        '螺纹钢',   'Rebar',               '螺纹',   'Construction steel product'),
    ('commodity', 'HRC',          '热轧卷板', 'Hot Rolled Coil',     '热卷',   'Flat steel product'),
    ('commodity', 'SCRAP',        '废钢',     'Steel Scrap',         '废钢',   'Steel scrap used in EAF route')
) AS v(type_code, entity_code, entity_name_cn, entity_name_en, short_name, description)
ON et.type_code = v.type_code
ON CONFLICT (entity_code) DO NOTHING;

-- ========= industries =========
INSERT INTO core.entity (
    entity_type_id, entity_code, entity_name_cn, entity_name_en, short_name, description
)
SELECT et.entity_type_id, v.entity_code, v.entity_name_cn, v.entity_name_en, v.short_name, v.description
FROM core.entity_type et
JOIN (
    VALUES
    ('industry', 'BLACK_CHAIN',      '黑色产业链', 'Black Industry Chain', '黑色链', 'Steel related commodity chain'),
    ('industry', 'STEEL_INDUSTRY',   '钢铁行业',   'Steel Industry',       '钢铁',   'Steel production and processing'),
    ('industry', 'REAL_ESTATE',      '房地产',     'Real Estate',          '地产',   'Property development and construction'),
    ('industry', 'INFRASTRUCTURE',   '基础设施',   'Infrastructure',       '基建',   'Infrastructure investment and construction'),
    ('industry', 'MANUFACTURING',    '制造业',     'Manufacturing',        '制造业', 'Manufacturing sector')
) AS v(type_code, entity_code, entity_name_cn, entity_name_en, short_name, description)
ON et.type_code = v.type_code
ON CONFLICT (entity_code) DO NOTHING;

-- ========= countries =========
INSERT INTO core.entity (
    entity_type_id, entity_code, entity_name_cn, entity_name_en, short_name, description
)
SELECT et.entity_type_id, v.entity_code, v.entity_name_cn, v.entity_name_en, v.short_name, v.description
FROM core.entity_type et
JOIN (
    VALUES
    ('country', 'CHINA',     '中国',   'China',      '中国',   'Domestic market'),
    ('country', 'AUSTRALIA', '澳大利亚', 'Australia', '澳洲',   'Major iron ore exporter'),
    ('country', 'BRAZIL',    '巴西',   'Brazil',     '巴西',   'Major iron ore exporter'),
    ('country', 'MONGOLIA',  '蒙古',   'Mongolia',   '蒙古',   'Major coking coal import source')
) AS v(type_code, entity_code, entity_name_cn, entity_name_en, short_name, description)
ON et.type_code = v.type_code
ON CONFLICT (entity_code) DO NOTHING;

-- ========= provinces =========
INSERT INTO core.entity (
    entity_type_id, entity_code, entity_name_cn, entity_name_en, short_name, description
)
SELECT et.entity_type_id, v.entity_code, v.entity_name_cn, v.entity_name_en, v.short_name, v.description
FROM core.entity_type et
JOIN (
    VALUES
    ('province', 'SHANXI',       '山西',     'Shanxi',       '山西',     'Major coking coal production region'),
    ('province', 'INNER_MONGOLIA', '内蒙古', 'Inner Mongolia','内蒙古',   'Major coal production region'),
    ('province', 'TANGSHAN',     '唐山',     'Tangshan',     '唐山',     'Major steelmaking hub')
) AS v(type_code, entity_code, entity_name_cn, entity_name_en, short_name, description)
ON et.type_code = v.type_code
ON CONFLICT (entity_code) DO NOTHING;

-- ========= ports =========
INSERT INTO core.entity (
    entity_type_id, entity_code, entity_name_cn, entity_name_en, short_name, description
)
SELECT et.entity_type_id, v.entity_code, v.entity_name_cn, v.entity_name_en, v.short_name, v.description
FROM core.entity_type et
JOIN (
    VALUES
    ('port', 'QINGDAO_PORT', '青岛港', 'Qingdao Port', '青岛港', 'Major iron ore port'),
    ('port', 'RIZHAO_PORT',  '日照港', 'Rizhao Port',  '日照港', 'Major iron ore port')
) AS v(type_code, entity_code, entity_name_cn, entity_name_en, short_name, description)
ON et.type_code = v.type_code
ON CONFLICT (entity_code) DO NOTHING;