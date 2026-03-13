INSERT INTO core.indicator_def (
    indicator_code,
    indicator_name_cn,
    indicator_name_en,
    category,
    unit,
    frequency,
    direction_hint,
    description
)
VALUES
-- Iron ore
('iron_ore_port_inventory',      '铁矿石港口库存',     'Iron Ore Port Inventory',      'inventory',   '万吨', 'weekly',  'inventory_draw_bullish', 'Port inventory of iron ore in major Chinese ports'),
('iron_ore_arrival_volume',      '铁矿石到港量',       'Iron Ore Arrival Volume',      'flow',        '万吨', 'weekly',  'higher_supply_bearish',  'Iron ore arrivals at Chinese ports'),
('iron_ore_shipment_volume',     '铁矿石发运量',       'Iron Ore Shipment Volume',     'flow',        '万吨', 'weekly',  'higher_supply_bearish',  'Seaborne shipment volume from major exporters'),
('iron_ore_import_volume',       '铁矿石进口量',       'Iron Ore Import Volume',       'trade_flow',  '万吨', 'monthly', 'higher_supply_bearish',  'China iron ore import volume'),
('iron_ore_futures_close',       '铁矿石期货收盘价',   'Iron Ore Futures Close',       'price',       '元/吨', 'daily',   'price_up_bullish',       'Iron ore futures closing price'),

-- Coking coal
('coking_coal_port_inventory',   '焦煤港口库存',       'Coking Coal Port Inventory',   'inventory',   '万吨', 'weekly',  'inventory_draw_bullish', 'Port inventory of coking coal'),
('coking_coal_import_volume',    '焦煤进口量',         'Coking Coal Import Volume',    'trade_flow',  '万吨', 'monthly', 'higher_supply_bearish',  'China coking coal import volume'),
('coal_wash_plant_utilization',  '洗煤厂开工率',       'Coal Wash Plant Utilization',  'utilization', '%',    'weekly',  'higher_supply_bearish',  'Operating rate of coal washing plants'),
('coking_coal_futures_close',    '焦煤期货收盘价',     'Coking Coal Futures Close',    'price',       '元/吨', 'daily',   'price_up_bullish',       'Coking coal futures closing price'),

-- Coke
('coke_inventory',               '焦炭库存',           'Coke Inventory',               'inventory',   '万吨', 'weekly',  'inventory_draw_bullish', 'Inventory of coke'),
('coke_plant_utilization',       '焦化厂开工率',       'Coke Plant Utilization',       'utilization', '%',    'weekly',  'higher_supply_bearish',  'Operating rate of coke plants'),
('coke_futures_close',           '焦炭期货收盘价',     'Coke Futures Close',           'price',       '元/吨', 'daily',   'price_up_bullish',       'Coke futures closing price'),

-- Steel / rebar
('blast_furnace_utilization',    '高炉开工率',         'Blast Furnace Utilization',    'utilization', '%',    'weekly',  'higher_demand_bullish',  'Operating rate of blast furnaces'),
('hot_metal_output',             '铁水产量',           'Hot Metal Output',             'production',  '万吨', 'weekly',  'higher_demand_bullish',  'Hot metal output from blast furnaces'),
('rebar_social_inventory',       '螺纹钢社会库存',     'Rebar Social Inventory',       'inventory',   '万吨', 'weekly',  'inventory_draw_bullish', 'Social inventory of rebar'),
('rebar_mill_inventory',         '螺纹钢钢厂库存',     'Rebar Mill Inventory',         'inventory',   '万吨', 'weekly',  'inventory_draw_bullish', 'Mill inventory of rebar'),
('rebar_apparent_consumption',   '螺纹钢表观消费',     'Rebar Apparent Consumption',   'demand',      '万吨', 'weekly',  'higher_demand_bullish',  'Apparent consumption of rebar'),
('rebar_futures_close',          '螺纹钢期货收盘价',   'Rebar Futures Close',          'price',       '元/吨', 'daily',   'price_up_bullish',       'Rebar futures closing price'),
('hrc_futures_close',            '热卷期货收盘价',     'HRC Futures Close',            'price',       '元/吨', 'daily',   'price_up_bullish',       'HRC futures closing price'),

-- Derived metric
('steel_mill_margin',            '钢厂利润',           'Steel Mill Margin',            'derived',     '元/吨', 'daily',   'higher_margin_bullish',  'Indicative steel mill margin')
ON CONFLICT (indicator_code) DO NOTHING;

-- ========= map indicators to entities =========
INSERT INTO core.entity_indicator_map (entity_id, indicator_id, importance_rank, role_type, metadata)
SELECT e.entity_id, i.indicator_id, x.importance_rank, x.role_type, '{}'::jsonb
FROM (
    VALUES
    ('IRON_ORE',    'iron_ore_port_inventory',     1, 'primary'),
    ('IRON_ORE',    'iron_ore_arrival_volume',     2, 'primary'),
    ('IRON_ORE',    'iron_ore_shipment_volume',    3, 'primary'),
    ('IRON_ORE',    'iron_ore_import_volume',      4, 'primary'),
    ('IRON_ORE',    'iron_ore_futures_close',      5, 'market_price'),

    ('COKING_COAL', 'coking_coal_port_inventory',  1, 'primary'),
    ('COKING_COAL', 'coking_coal_import_volume',   2, 'primary'),
    ('COKING_COAL', 'coal_wash_plant_utilization', 3, 'primary'),
    ('COKING_COAL', 'coking_coal_futures_close',   4, 'market_price'),

    ('COKE',        'coke_inventory',              1, 'primary'),
    ('COKE',        'coke_plant_utilization',      2, 'primary'),
    ('COKE',        'coke_futures_close',          3, 'market_price'),

    ('REBAR',       'rebar_social_inventory',      1, 'primary'),
    ('REBAR',       'rebar_mill_inventory',        2, 'primary'),
    ('REBAR',       'rebar_apparent_consumption',  3, 'primary'),
    ('REBAR',       'rebar_futures_close',         4, 'market_price'),

    ('HRC',         'hrc_futures_close',           1, 'market_price'),

    ('CRUDE_STEEL', 'blast_furnace_utilization',   1, 'chain_metric'),
    ('CRUDE_STEEL', 'hot_metal_output',            2, 'chain_metric'),
    ('CRUDE_STEEL', 'steel_mill_margin',           3, 'derived_metric')
) AS x(entity_code, indicator_code, importance_rank, role_type)
JOIN core.entity e ON e.entity_code = x.entity_code
JOIN core.indicator_def i ON i.indicator_code = x.indicator_code
ON CONFLICT (entity_id, indicator_id) DO NOTHING;