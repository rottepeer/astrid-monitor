CREATE TABLE IF NOT EXISTS messages (
    time TIMESTAMPTZ NOT NULL,
    address int NOT NULL,
    message TEXT NOT NULL
);

SELECT create_hypertable('messages', 'time', if_not_exists => TRUE);

CREATE INDEX idx_time_address_time ON messages(address, time DESC);