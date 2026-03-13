INSERT INTO core.relationship_type (type_code, type_name, description, is_directed)
VALUES
('upstream_of', '上游于', 'From upstream product to downstream product', TRUE),
('consumed_by', '被消费于', 'Commodity consumed by a downstream industry', TRUE),
('belongs_to', '属于', 'Entity belongs to a sector or category', TRUE),
('traded_on', '交易于', 'Commodity is traded on exchange', TRUE),
('imported_from', '进口来源于', 'Commodity imports originate from country/region', TRUE),
('produced_in', '生产于', 'Commodity produced in country/region/province', TRUE),
('affected_by', '受影响于', 'Entity affected by another entity or factor', TRUE),
('substitutes', '替代关系', 'Substitution relationship', FALSE)
ON CONFLICT (type_code) DO NOTHING;