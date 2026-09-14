-- Create the assets table if it doesn't exist
CREATE TABLE IF NOT EXISTS assets (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data (ON CONFLICT DO NOTHING prevents errors on restarts)
INSERT INTO assets (name, description) VALUES
    ('Server-01', 'Production web server'),
    ('Database-01', 'Main PostgreSQL database'),
    ('Load-Balancer', 'Nginx load balancer')
ON CONFLICT DO NOTHING;