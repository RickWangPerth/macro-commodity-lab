-- =========================================
-- core.entity_type
-- =========================================
CREATE TABLE IF NOT EXISTS core.entity_type (
    entity_type_id      BIGSERIAL PRIMARY KEY,
    type_code           TEXT NOT NULL UNIQUE,
    type_name           TEXT NOT NULL,
    description         TEXT
);

-- =========================================
-- core.entity
-- =========================================
CREATE TABLE IF NOT EXISTS core.entity (
    entity_id           BIGSERIAL PRIMARY KEY,
    entity_type_id      BIGINT NOT NULL REFERENCES core.entity_type(entity_type_id),
    entity_code         TEXT NOT NULL UNIQUE,
    entity_name_cn      TEXT NOT NULL,
    entity_name_en      TEXT,
    short_name          TEXT,
    status              TEXT NOT NULL DEFAULT 'active',
    description         TEXT,
    metadata            JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_entity_type_id ON core.entity(entity_type_id);
CREATE INDEX IF NOT EXISTS idx_entity_code ON core.entity(entity_code);

-- =========================================
-- core.relationship_type
-- =========================================
CREATE TABLE IF NOT EXISTS core.relationship_type (
    relationship_type_id    BIGSERIAL PRIMARY KEY,
    type_code               TEXT NOT NULL UNIQUE,
    type_name               TEXT NOT NULL,
    description             TEXT,
    is_directed             BOOLEAN NOT NULL DEFAULT TRUE
);

-- =========================================
-- core.entity_relationship
-- =========================================
CREATE TABLE IF NOT EXISTS core.entity_relationship (
    relationship_id         BIGSERIAL PRIMARY KEY,
    from_entity_id          BIGINT NOT NULL REFERENCES core.entity(entity_id),
    to_entity_id            BIGINT NOT NULL REFERENCES core.entity(entity_id),
    relationship_type_id    BIGINT NOT NULL REFERENCES core.relationship_type(relationship_type_id),
    valid_from              DATE,
    valid_to                DATE,
    strength_score          NUMERIC(10,4),
    direction_note          TEXT,
    metadata                JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at              TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at              TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_entity_relationship
        UNIQUE (from_entity_id, to_entity_id, relationship_type_id, valid_from)
);

CREATE INDEX IF NOT EXISTS idx_entity_relationship_from ON core.entity_relationship(from_entity_id);
CREATE INDEX IF NOT EXISTS idx_entity_relationship_to ON core.entity_relationship(to_entity_id);
CREATE INDEX IF NOT EXISTS idx_entity_relationship_type ON core.entity_relationship(relationship_type_id);

-- =========================================
-- core.indicator_def
-- =========================================
CREATE TABLE IF NOT EXISTS core.indicator_def (
    indicator_id         BIGSERIAL PRIMARY KEY,
    indicator_code       TEXT NOT NULL UNIQUE,
    indicator_name_cn    TEXT NOT NULL,
    indicator_name_en    TEXT,
    category             TEXT NOT NULL,
    unit                 TEXT,
    frequency            TEXT,
    direction_hint       TEXT,
    description          TEXT,
    formula_expression   TEXT,
    metadata             JSONB NOT NULL DEFAULT '{}'::jsonb
);

CREATE INDEX IF NOT EXISTS idx_indicator_code ON core.indicator_def(indicator_code);

-- =========================================
-- core.entity_indicator_map
-- =========================================
CREATE TABLE IF NOT EXISTS core.entity_indicator_map (
    entity_indicator_map_id   BIGSERIAL PRIMARY KEY,
    entity_id                 BIGINT NOT NULL REFERENCES core.entity(entity_id),
    indicator_id              BIGINT NOT NULL REFERENCES core.indicator_def(indicator_id),
    importance_rank           INTEGER,
    role_type                 TEXT,
    metadata                  JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT uq_entity_indicator UNIQUE (entity_id, indicator_id)
);

CREATE INDEX IF NOT EXISTS idx_entity_indicator_map_entity ON core.entity_indicator_map(entity_id);
CREATE INDEX IF NOT EXISTS idx_entity_indicator_map_indicator ON core.entity_indicator_map(indicator_id);

-- =========================================
-- core.exchange_contract
-- =========================================
CREATE TABLE IF NOT EXISTS core.exchange_contract (
    contract_id          BIGSERIAL PRIMARY KEY,
    entity_id            BIGINT NOT NULL REFERENCES core.entity(entity_id),
    exchange_entity_id   BIGINT NOT NULL REFERENCES core.entity(entity_id),
    contract_code        TEXT NOT NULL,
    contract_name        TEXT NOT NULL,
    quote_unit           TEXT,
    lot_size             NUMERIC(18,6),
    tick_size            NUMERIC(18,6),
    listing_date         DATE,
    delisting_date       DATE,
    status               TEXT NOT NULL DEFAULT 'active',
    metadata             JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT uq_exchange_contract UNIQUE (exchange_entity_id, contract_code)
);

CREATE INDEX IF NOT EXISTS idx_exchange_contract_entity ON core.exchange_contract(entity_id);
CREATE INDEX IF NOT EXISTS idx_exchange_contract_exchange ON core.exchange_contract(exchange_entity_id);