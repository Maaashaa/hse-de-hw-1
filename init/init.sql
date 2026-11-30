CREATE SCHEMA IF NOT EXISTS stg;

CREATE TABLE IF NOT EXISTS stg.economic_indicators (
    country_code VARCHAR(3) NOT NULL,
    country_name TEXT NOT NULL,
    indicator_code VARCHAR(50) NOT NULL,
    indicator_name TEXT NOT NULL,
    year SMALLINT NOT NULL,
    value NUMERIC,
    source_updated_at DATE,
    loaded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (country_code, indicator_code, year)
);
