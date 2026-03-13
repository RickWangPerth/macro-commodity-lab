-- =========================================
-- market.observation
-- =========================================
CREATE TABLE IF NOT EXISTS market.observation (
    observation_id        BIGSERIAL PRIMARY KEY,
    entity_id             BIGINT NOT NULL REFERENCES core.entity(entity_id),
    indicator_id          BIGINT NOT NULL REFERENCES core.indicator_def(indicator_id),
    observed_at           DATE NOT NULL,
    value_num             NUMERIC(30,10),
    value_text            TEXT,
    unit                  TEXT,
    frequency             TEXT,
    source_id             BIGINT REFERENCES ingest.data_source(source_id),
    confidence_score      NUMERIC(6,4),
    revision_no           INTEGER NOT NULL DEFAULT 1,
    is_latest             BOOLEAN NOT NULL DEFAULT TRUE,
    metadata              JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at            TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_market_observation UNIQUE (entity_id, indicator_id, observed_at, revision_no)
);

CREATE INDEX IF NOT EXISTS idx_market_observation_entity ON market.observation(entity_id);
CREATE INDEX IF NOT EXISTS idx_market_observation_indicator ON market.observation(indicator_id);
CREATE INDEX IF NOT EXISTS idx_market_observation_date ON market.observation(observed_at);

-- =========================================
-- market.price_series
-- =========================================
CREATE TABLE IF NOT EXISTS market.price_series (
    price_id              BIGSERIAL PRIMARY KEY,
    contract_id           BIGINT REFERENCES core.exchange_contract(contract_id),
    entity_id             BIGINT REFERENCES core.entity(entity_id),
    trade_date            DATE NOT NULL,
    open_price            NUMERIC(20,6),
    high_price            NUMERIC(20,6),
    low_price             NUMERIC(20,6),
    close_price           NUMERIC(20,6),
    settlement_price      NUMERIC(20,6),
    volume                NUMERIC(30,6),
    open_interest         NUMERIC(30,6),
    turnover              NUMERIC(30,6),
    source_id             BIGINT REFERENCES ingest.data_source(source_id),
    metadata              JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT uq_price_series UNIQUE (contract_id, trade_date)
);

CREATE INDEX IF NOT EXISTS idx_price_series_trade_date ON market.price_series(trade_date);
CREATE INDEX IF NOT EXISTS idx_price_series_entity ON market.price_series(entity_id);

-- =========================================
-- market.flow_data
-- =========================================
CREATE TABLE IF NOT EXISTS market.flow_data (
    flow_id               BIGSERIAL PRIMARY KEY,
    entity_id             BIGINT NOT NULL REFERENCES core.entity(entity_id),
    flow_type             TEXT NOT NULL,
    origin_entity_id      BIGINT REFERENCES core.entity(entity_id),
    destination_entity_id BIGINT REFERENCES core.entity(entity_id),
    observed_at           DATE NOT NULL,
    value_num             NUMERIC(30,10) NOT NULL,
    unit                  TEXT,
    source_id             BIGINT REFERENCES ingest.data_source(source_id),
    metadata              JSONB NOT NULL DEFAULT '{}'::jsonb
);

CREATE INDEX IF NOT EXISTS idx_flow_data_entity ON market.flow_data(entity_id);
CREATE INDEX IF NOT EXISTS idx_flow_data_date ON market.flow_data(observed_at);
CREATE INDEX IF NOT EXISTS idx_flow_data_flow_type ON market.flow_data(flow_type);

-- =========================================
-- market.derived_metric
-- =========================================
CREATE TABLE IF NOT EXISTS market.derived_metric (
    derived_metric_id     BIGSERIAL PRIMARY KEY,
    entity_id             BIGINT REFERENCES core.entity(entity_id),
    indicator_id          BIGINT REFERENCES core.indicator_def(indicator_id),
    observed_at           DATE NOT NULL,
    value_num             NUMERIC(30,10) NOT NULL,
    unit                  TEXT,
    calc_method           TEXT,
    formula_snapshot      TEXT,
    metadata              JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at            TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_derived_metric_entity ON market.derived_metric(entity_id);
CREATE INDEX IF NOT EXISTS idx_derived_metric_indicator ON market.derived_metric(indicator_id);
CREATE INDEX IF NOT EXISTS idx_derived_metric_date ON market.derived_metric(observed_at);