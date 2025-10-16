-- Insert sample users
INSERT INTO users (user_entered_id, name, age) VALUES
('abc:1', 'Alice Smith', 28),
('abc:2', 'Bob Johnson', 35),
('abc:3', 'Charlie Lee', 42);

-- Insert sample questionnaire responses
INSERT INTO questionnaire (user_id, responses) VALUES
(1, '{"question_1": "Yes", "question_2": "No", "comments": "Great experience!"}'),
(2, '{"question_1": "No", "question_2": "Yes", "comments": "Could be better."}'),
(3, '{"question_1": "Yes", "question_2": "Yes", "comments": "Loved it!"}');