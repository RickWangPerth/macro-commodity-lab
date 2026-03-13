INSERT INTO core.entity_type (type_code, type_name, description)
VALUES
('commodity', '商品', 'Tradable commodity or industrial product'),
('industry', '行业', 'Downstream or related industry'),
('exchange', '交易所', 'Futures exchange'),
('country', '国家/地区', 'Country or region'),
('province', '省份/地区', 'Province or domestic producing region'),
('port', '港口', 'Port or logistics hub'),
('company', '公司', 'Producer, miner, mill or trader'),
('facility', '设施', 'Plant, mill, mine, etc.')
ON CONFLICT (type_code) DO NOTHING;