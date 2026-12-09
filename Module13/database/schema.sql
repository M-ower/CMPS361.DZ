
-- Module 13: AutoKnowledge Chatbot
-- Database: chatbotdb

CREATE TABLE IF NOT EXISTS chatbot_knowledge (
    id SERIAL PRIMARY KEY,
    question VARCHAR(255) NOT NULL UNIQUE,
    answer TEXT NOT NULL,
    alternative_questions TEXT[] DEFAULT '{}',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index for faster question lookups
CREATE INDEX IF NOT EXISTS idx_chatbot_question
ON chatbot_knowledge (LOWER(question));

-- Insert predefined automotive knowledge

INSERT INTO chatbot_knowledge
(question, answer, alternative_questions)
VALUES

(
    'Who founded Ford Motor Company?',
    'Henry Ford founded Ford Motor Company in 1903 with several business partners and investors.',
    ARRAY['Who started Ford?', 'Who is the founder of Ford?', 'Who created Ford Motor Company?']
),

(
    'When was the Ford Mustang introduced?',
    'The Ford Mustang was introduced to the public in April 1964 and became one of the most recognizable American sports cars.',
    ARRAY['What year did the Mustang come out?', 'When did Ford release the Mustang?', 'How old is the Ford Mustang?']
),

(
    'What was the first automobile?',
    'Karl Benz developed the Benz Patent-Motorwagen in the 1880s. It is widely recognized as the first practical automobile powered by an internal combustion engine.',
    ARRAY['Who invented the first car?', 'What was the first car ever made?', 'Who created the automobile?']
),

(
    'What is horsepower?',
    'Horsepower is a unit used to measure engine power. It describes how quickly an engine can perform work.',
    ARRAY['What does HP mean in cars?', 'What does horsepower measure?', 'What is HP?']
),

(
    'What is torque?',
    'Torque is a measure of rotational force. In a vehicle, engine torque helps determine how strongly the engine can turn the wheels.',
    ARRAY['What does torque mean?', 'What is engine torque?', 'What does torque do in a car?']
),

(
    'What is the difference between AWD and 4WD?',
    'All-Wheel Drive (AWD) generally distributes power to all four wheels automatically. Four-Wheel Drive (4WD) is commonly designed for off-road conditions and may allow the driver to select when four-wheel drive is engaged.',
    ARRAY['What is AWD?', 'What is 4WD?', 'How are AWD and 4WD different?']
),

(
    'What is a hybrid vehicle?',
    'A hybrid vehicle uses both an internal combustion engine and an electric motor to help power the vehicle.',
    ARRAY['How does a hybrid car work?', 'What is a hybrid car?', 'Does a hybrid use gas and electricity?']
),

(
    'What is an electric vehicle?',
    'An electric vehicle (EV) uses an electric motor powered by electricity stored in a rechargeable battery instead of relying on a traditional gasoline engine.',
    ARRAY['What is an EV?', 'How does an electric car work?', 'What powers an electric vehicle?']
),

(
    'When was the Chevrolet Corvette introduced?',
    'The Chevrolet Corvette was introduced in 1953. It became one of the most famous American sports cars.',
    ARRAY['What year did the Corvette come out?', 'When was the first Corvette made?', 'How old is the Corvette?']
),

(
    'What does ABS mean in a car?',
    'ABS stands for Anti-lock Braking System. It helps prevent the wheels from locking during hard braking, allowing the driver to maintain better steering control.',
    ARRAY['What is ABS?', 'What does anti-lock braking mean?', 'How does ABS work?']
),

(
    'What is the purpose of engine oil?',
    'Engine oil lubricates moving engine parts, reduces friction, helps control heat, and protects the engine from wear.',
    ARRAY['Why do cars need oil?', 'What does motor oil do?', 'Why is engine oil important?']
),

(
    'What is a VIN number?',
    'VIN stands for Vehicle Identification Number. It is a unique 17-character code used to identify modern vehicles.',
    ARRAY['What does VIN stand for?', 'Where can I find my VIN?', 'What is a vehicle identification number?']
)

ON CONFLICT (question) DO NOTHING;
