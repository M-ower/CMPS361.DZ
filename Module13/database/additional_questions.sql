
-- Module 13B: Additional AutoKnowledge Questions
-- Database: chatbotdb
-- Adds 15 automotive questions to the existing knowledge base.

INSERT INTO chatbot_knowledge
(question, answer, alternative_questions)
VALUES

(
    'Who founded Toyota?',
    'Toyota Motor Corporation was established in 1937 by Kiichiro Toyoda. The company grew from the automobile division of Toyoda Automatic Loom Works.',
    ARRAY['Who started Toyota?', 'Who created Toyota?', 'Who is the founder of Toyota?']
),

(
    'Who founded Honda?',
    'Honda Motor Co. was founded in 1948 by Soichiro Honda, together with business partner Takeo Fujisawa.',
    ARRAY['Who started Honda?', 'Who created Honda?', 'Who is the founder of Honda?']
),

(
    'What is a turbocharger?',
    'A turbocharger is a device that uses exhaust gases to spin a turbine. This turbine compresses incoming air and sends more oxygen into the engine, allowing it to produce more power.',
    ARRAY['How does a turbo work?', 'What does a turbo do?', 'Why do cars have turbochargers?']
),

(
    'What is the difference between a V6 and V8 engine?',
    'A V6 engine has six cylinders arranged in two banks, while a V8 engine has eight cylinders arranged in two banks. V8 engines generally have greater power potential, while V6 engines are often smaller and more fuel efficient.',
    ARRAY['How many cylinders does a V6 have?', 'How many cylinders does a V8 have?', 'Is a V8 stronger than a V6?']
),

(
    'What does engine displacement mean?',
    'Engine displacement is the total volume swept by all the pistons inside the engine cylinders. It is commonly measured in liters or cubic centimeters. Larger displacement can allow an engine to produce more power, depending on its design.',
    ARRAY['What is engine size?', 'What does 2.0L mean in a car?', 'How is engine displacement measured?']
),

(
    'How does a diesel engine work?',
    'A diesel engine compresses air inside its cylinders until it becomes very hot. Diesel fuel is then injected into the compressed air and ignites. Unlike a traditional gasoline engine, a diesel engine does not use spark plugs to ignite the fuel.',
    ARRAY['What makes a diesel engine different?', 'How does diesel combustion work?', 'Does a diesel engine use spark plugs?']
),

(
    'What is cruise control?',
    'Cruise control is a vehicle feature that maintains a selected driving speed without requiring the driver to continuously press the accelerator. Some modern vehicles also offer adaptive cruise control, which can adjust speed to maintain distance from vehicles ahead.',
    ARRAY['How does cruise control work?', 'What does cruise control do?', 'What is adaptive cruise control?']
),

(
    'What is traction control?',
    'Traction control is a vehicle safety system that helps prevent the drive wheels from spinning excessively during acceleration. It can reduce engine power or apply braking to help maintain traction.',
    ARRAY['How does traction control work?', 'What does TCS mean in a car?', 'Why does my traction control light come on?']
),

(
    'What is an airbag?',
    'An airbag is a vehicle safety device designed to inflate rapidly during certain collisions. It helps protect occupants by providing a cushion and works together with seat belts as part of the vehicle restraint system.',
    ARRAY['How do airbags work?', 'What is the purpose of an airbag?', 'Are airbags part of car safety systems?']
),

(
    'How does an automatic transmission work?',
    'An automatic transmission changes gear ratios automatically based on vehicle speed, engine load, and other driving conditions. It allows the driver to accelerate and slow down without manually shifting gears.',
    ARRAY['What is an automatic gearbox?', 'How does an automatic gearbox work?', 'What does an automatic transmission do?']
),

(
    'When should engine oil be changed?',
    'Engine oil should be changed according to the maintenance schedule in the vehicle owner manual or the vehicle oil-life monitoring system. The recommended interval can vary depending on the vehicle, oil type, and driving conditions.',
    ARRAY['How often should I change my oil?', 'When does a car need an oil change?', 'How frequently should engine oil be replaced?']
),

(
    'What does engine coolant do?',
    'Engine coolant helps regulate engine temperature by carrying heat away from the engine. It also helps protect the cooling system against freezing, boiling, and corrosion.',
    ARRAY['What is antifreeze?', 'Why does a car need coolant?', 'What is the purpose of engine coolant?']
),

(
    'What are brake pads?',
    'Brake pads are friction components in a disc braking system. When the driver presses the brake pedal, the pads press against the brake rotors to slow down or stop the vehicle.',
    ARRAY['How do brake pads work?', 'What is the purpose of brake pads?', 'When should brake pads be replaced?']
),

(
    'Why is tire pressure important?',
    'Proper tire pressure helps maintain vehicle handling, braking performance, tire life, and fuel efficiency. Drivers should check the recommended pressure listed on the vehicle door-jamb label or in the owner manual.',
    ARRAY['How does tire pressure affect driving?', 'Why should I check my tire pressure?', 'What is the correct tire pressure?']
),

(
    'What does an alternator do?',
    'An alternator generates electrical power while the engine is running. It supplies electricity to vehicle systems and helps recharge the battery.',
    ARRAY['How does a car alternator work?', 'Does the alternator charge the battery?', 'What is the purpose of an alternator?']
)

ON CONFLICT (question) DO NOTHING;
