-- Create Users table
CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,                     -- Auto-incrementing unique ID
    pdfn VARCHAR(50) UNIQUE NOT NULL,               -- User-provided ID, must be unique
    name VARCHAR(100) NOT NULL,                     -- User's name
    age INT CHECK (age >= 0),                       -- User's age, must be non-negative
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,    -- Timestamp of initial submission
    date_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP    -- Timestamp of latest modification
);
