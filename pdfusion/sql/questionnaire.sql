-- Create Questionnaire table
CREATE TABLE IF NOT EXISTS questionnaire (
    response_id SERIAL PRIMARY KEY,                     -- Unique response ID
    user_id INT REFERENCES users(user_id) ON DELETE CASCADE,  -- Foreign key to Users table
    responses JSONB NOT NULL,                           -- JSONB object storing all form responses
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,    -- Timestamp of initial submission
    date_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP    -- Timestamp of latest modification
);