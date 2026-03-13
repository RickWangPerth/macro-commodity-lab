INSERT INTO ingest.data_source (
    source_code,
    source_name,
    source_type,
    base_url,
    access_type,
    default_frequency,
    owner_note,
    metadata
)
VALUES
('dce',        '大连商品交易所',       'exchange',     'https://www.dce.com.cn',                'public_free', 'daily',   'DCE market and contract data', '{}'::jsonb),
('shfe',       '上海期货交易所',       'exchange',     'https://www.shfe.com.cn',               'public_free', 'daily',   'SHFE market data', '{}'::jsonb),
('customs_cn', '中国海关总署',         'government',   'https://www.customs.gov.cn',            'public_free', 'monthly', 'China customs import/export data', '{}'::jsonb),
('nbs_cn',     '中国国家统计局',       'government',   'https://www.stats.gov.cn',              'public_free', 'monthly', 'China macro and industry statistics', '{}'::jsonb),
('mysteel',    'Mysteel / 上海钢联',  'industry_data','https://www.mysteel.com',               'paid_mixed',  'daily',   'Steel industry and inventory data', '{}'::jsonb)
ON CONFLICT (source_code) DO NOTHING;