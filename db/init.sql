-- Initialize database
CREATE TABLE IF NOT EXISTS app_logs (
    id SERIAL PRIMARY KEY,
    event VARCHAR(255),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO app_logs (event) VALUES ('Application started');
