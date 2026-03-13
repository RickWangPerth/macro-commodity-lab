-- =========================================
-- ingest.data_source
-- =========================================
CREATE TABLE IF NOT EXISTS ingest.data_source (
    source_id            BIGSERIAL PRIMARY KEY,
    source_code          TEXT NOT NULL UNIQUE,
    source_name          TEXT NOT NULL,
    source_type          TEXT NOT NULL,
    base_url             TEXT,
    access_type          TEXT NOT NULL,
    default_frequency    TEXT,
    owner_note           TEXT,
    metadata             JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at           TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- =========================================
-- ingest.source_series_map
-- =========================================
CREATE TABLE IF NOT EXISTS ingest.source_series_map (
    source_series_map_id   BIGSERIAL PRIMARY KEY,
    source_id              BIGINT NOT NULL REFERENCES ingest.data_source(source_id),
    source_series_code     TEXT NOT NULL,
    source_series_name     TEXT,
    indicator_id           BIGINT REFERENCES core.indicator_def(indicator_id),
    entity_id              BIGINT REFERENCES core.entity(entity_id),
    transform_rule         JSONB NOT NULL DEFAULT '{}'::jsonb,
    is_active              BOOLEAN NOT NULL DEFAULT TRUE,
    metadata               JSONB NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT uq_source_series UNIQUE (source_id, source_series_code, entity_id)
);

-- =========================================
-- ingest.raw_observation
-- =========================================
CREATE TABLE IF NOT EXISTS ingest.raw_observation (
    raw_observation_id    BIGSERIAL PRIMARY KEY,
    source_id             BIGINT NOT NULL REFERENCES ingest.data_source(source_id),
    source_series_code    TEXT,
    observed_at           DATE NOT NULL,
    published_at          TIMESTAMPTZ,
    raw_value_text        TEXT,
    raw_value_num         NUMERIC(30,10),
    raw_unit              TEXT,
    payload               JSONB NOT NULL DEFAULT '{}'::jsonb,
    ingest_batch_id       TEXT,
    created_at            TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_raw_observation_source ON ingest.raw_observation(source_id);
CREATE INDEX IF NOT EXISTS idx_raw_observation_date ON ingest.raw_observation(observed_at);