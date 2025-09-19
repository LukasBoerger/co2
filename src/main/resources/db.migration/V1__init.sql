CREATE TABLE organisation
(
    id         BIGSERIAL PRIMARY KEY,
    name       TEXT        NOT NULL,
    logo_url   TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE app_user
(
    id            BIGSERIAL PRIMARY KEY,
    org_id        BIGINT      NOT NULL REFERENCES organisation (id),
    email         TEXT UNIQUE NOT NULL,
    password_hash TEXT        NOT NULL,
    role          TEXT        NOT NULL,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE emission_factor
(
    id                 BIGSERIAL PRIMARY KEY,
    country            TEXT           NOT NULL,
    category           TEXT           NOT NULL,
    subcategory        TEXT,
    unit               TEXT           NOT NULL,
    factor_kg_per_unit NUMERIC(10, 6) NOT NULL,
    source             TEXT,
    valid_from         DATE           NOT NULL,
    valid_to           DATE
);
CREATE TABLE entry
(
    id          BIGSERIAL PRIMARY KEY,
    org_id      BIGINT         NOT NULL REFERENCES organisation (id),
    period_ym   CHAR(7)        NOT NULL,
    category    TEXT           NOT NULL,
    subcategory TEXT,
    unit        TEXT           NOT NULL,
    quantity    NUMERIC(18, 6) NOT NULL CHECK (quantity >= 0),
    notes       TEXT,
    created_by  BIGINT REFERENCES app_user (id),
    created_at  TIMESTAMPTZ    NOT NULL DEFAULT now()
);
CREATE INDEX idx_entry_org_period ON entry (org_id, period_ym);
CREATE TABLE emission
(
    id           BIGSERIAL PRIMARY KEY,
    org_id       BIGINT         NOT NULL REFERENCES organisation (id),
    period_ym    CHAR(7)        NOT NULL,
    category     TEXT           NOT NULL,
    subcategory  TEXT,
    co2e_kg      NUMERIC(18, 6) NOT NULL,
    calc_version INT            NOT NULL,
    created_at   TIMESTAMPTZ    NOT NULL DEFAULT now()
);
CREATE INDEX idx_emission_org_period ON emission (org_id, period_ym);
CREATE TABLE report_request
(
    id          BIGSERIAL PRIMARY KEY,
    org_id      BIGINT      NOT NULL REFERENCES organisation (id),
    period_from CHAR(7)     NOT NULL,
    period_to   CHAR(7)     NOT NULL,
    format      TEXT        NOT NULL,
    status      TEXT        NOT NULL,
    file_url    TEXT,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);
CREATE TABLE audit_log
(
    id          BIGSERIAL PRIMARY KEY,
    org_id      BIGINT      NOT NULL,
    entity_type TEXT        NOT NULL,
    entity_id   BIGINT      NOT NULL,
    action      TEXT        NOT NULL,
    actor_id    BIGINT,
    at          TIMESTAMPTZ NOT NULL DEFAULT now()
);
