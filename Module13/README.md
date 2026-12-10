# AutoKnowledge – Automotive Knowledge Chatbot

## 1. Project Description

AutoKnowledge is a knowledge-based chatbot that answers questions about automobiles, automotive history, engines, manufacturers, maintenance, and vehicle technology.

The purpose of this project is to create a simple chatbot that allows users to ask questions through a web interface and receive answers from a predefined automotive knowledge database.

Users can type their questions or select one of the suggested questions. The chatbot checks the question against its stored knowledge and displays the matching answer. If it cannot find an answer, it provides a fallback response asking the user to try another automotive-related question.

For Module 13B, I enhanced the chatbot by adding an automatic popup feature. When a visitor opens the webpage, the chatbot automatically appears after 10 seconds. Users can close the popup and reopen it using a floating button.

I also expanded the automotive knowledge database from 12 to 27 predefined questions.

## 2. Technology Stack

The following technologies were used to build AutoKnowledge:

- **HTML:** Creates the chatbot webpage and its structure.
- **CSS:** Handles the design, colors, layout, popup, and responsive appearance.
- **JavaScript:** Handles user interactions, automatically displays the chatbot after 10 seconds, and sends questions to the backend.
- **PHP:** Processes questions and retrieves answers from the database.
- **PostgreSQL:** Stores the predefined questions, answers, and alternative questions.
- **PDO:** Connects PHP to the PostgreSQL database.

## 3. Predefined Questions and Answers

AutoKnowledge currently supports 27 predefined automotive questions.

### Original Module 13 Questions

### 1. Who founded Ford Motor Company?

Henry Ford founded Ford Motor Company in 1903 with several business partners and investors.

### 2. When was the Ford Mustang introduced?

The Ford Mustang was introduced to the public in April 1964 and became one of the most recognizable American sports cars.

### 3. What was the first automobile?

Karl Benz developed the Benz Patent-Motorwagen in the 1880s. It is widely recognized as the first practical automobile powered by an internal combustion engine.

### 4. What is horsepower?

Horsepower is a unit used to measure engine power. It describes how quickly an engine can perform work.

### 5. What is torque?

Torque is a measure of rotational force. In a vehicle, engine torque helps determine how strongly the engine can turn the wheels.

### 6. What is the difference between AWD and 4WD?

All-Wheel Drive (AWD) generally distributes power to all four wheels automatically. Four-Wheel Drive (4WD) is commonly designed for off-road conditions and may allow the driver to select when four-wheel drive is engaged.

### 7. What is a hybrid vehicle?

A hybrid vehicle uses both an internal combustion engine and an electric motor to help power the vehicle.

### 8. What is an electric vehicle?

An electric vehicle (EV) uses an electric motor powered by electricity stored in a rechargeable battery instead of relying on a traditional gasoline engine.

### 9. When was the Chevrolet Corvette introduced?

The Chevrolet Corvette was introduced in 1953. It became one of the most famous American sports cars.

### 10. What does ABS mean in a car?

ABS stands for Anti-lock Braking System. It helps prevent the wheels from locking during hard braking, allowing the driver to maintain better steering control.

### 11. What is the purpose of engine oil?

Engine oil lubricates moving engine parts, reduces friction, helps control heat, and protects the engine from wear.

### 12. What is a VIN number?

VIN stands for Vehicle Identification Number. It is a unique 17-character code used to identify modern vehicles.

### Additional Module 13B Questions

### 13. Who founded Toyota?

Toyota Motor Corporation was established in 1937 by Kiichiro Toyoda. The company grew from the automobile division of Toyoda Automatic Loom Works.

### 14. Who founded Honda?

Honda Motor Co. was founded in 1948 by Soichiro Honda, together with business partner Takeo Fujisawa.

### 15. What is a turbocharger?

A turbocharger is a device that uses exhaust gases to spin a turbine. This turbine compresses incoming air and sends more oxygen into the engine, allowing it to produce more power.

### 16. What is the difference between a V6 and V8 engine?

A V6 engine has six cylinders arranged in two banks, while a V8 engine has eight cylinders arranged in two banks. V8 engines generally have greater power potential, while V6 engines are often smaller and more fuel efficient.

### 17. What does engine displacement mean?

Engine displacement is the total volume swept by all the pistons inside the engine cylinders. It is commonly measured in liters or cubic centimeters. Larger displacement can allow an engine to produce more power, depending on its design.

### 18. How does a diesel engine work?

A diesel engine compresses air inside its cylinders until it becomes very hot. Diesel fuel is then injected into the compressed air and ignites. Unlike a traditional gasoline engine, a diesel engine does not use spark plugs to ignite the fuel.

### 19. What is cruise control?

Cruise control is a vehicle feature that maintains a selected driving speed without requiring the driver to continuously press the accelerator. Some modern vehicles also offer adaptive cruise control, which can adjust speed to maintain distance from vehicles ahead.

### 20. What is traction control?

Traction control is a vehicle safety system that helps prevent the drive wheels from spinning excessively during acceleration. It can reduce engine power or apply braking to help maintain traction.

### 21. What is an airbag?

An airbag is a vehicle safety device designed to inflate rapidly during certain collisions. It helps protect occupants by providing a cushion and works together with seat belts as part of the vehicle restraint system.

### 22. How does an automatic transmission work?

An automatic transmission changes gear ratios automatically based on vehicle speed, engine load, and other driving conditions. It allows the driver to accelerate and slow down without manually shifting gears.

### 23. When should engine oil be changed?

Engine oil should be changed according to the maintenance schedule in the vehicle owner manual or the vehicle oil-life monitoring system. The recommended interval can vary depending on the vehicle, oil type, and driving conditions.

### 24. What does engine coolant do?

Engine coolant helps regulate engine temperature by carrying heat away from the engine. It also helps protect the cooling system against freezing, boiling, and corrosion.

### 25. What are brake pads?

Brake pads are friction components in a disc braking system. When the driver presses the brake pedal, the pads press against the brake rotors to slow down or stop the vehicle.

### 26. Why is tire pressure important?

Proper tire pressure helps maintain vehicle handling, braking performance, tire life, and fuel efficiency. Drivers should check the recommended pressure listed on the vehicle door-jamb label or in the owner manual.

### 27. What does an alternator do?

An alternator generates electrical power while the engine is running. It supplies electricity to vehicle systems and helps recharge the battery.

## 4. Main Features

- Displays a welcome message when the chatbot opens.
- Automatically displays the chatbot popup after a visitor spends 10 seconds on the webpage.
- Allows users to close the chatbot popup.
- Provides a floating button to reopen the chatbot.
- Allows users to enter questions through a text box.
- Includes a Send button to submit questions.
- Displays the conversation in a chat window.
- Provides suggested questions users can select.
- Uses case-insensitive question matching.
- Supports alternative question wording stored in the database.
- Provides a fallback response when a question is not recognized.
- Uses PostgreSQL to store the chatbot's knowledge.
- Uses JavaScript to communicate with the PHP backend.
- Includes a responsive interface with a dark automotive-themed design.

## 5. Challenges Faced and How I Overcame Them

One of the challenges I faced was connecting PHP to PostgreSQL. I had to configure the database connection and make sure PHP could communicate with the database correctly. I used PDO and environment variables to establish the connection without placing my database password directly in the source code.

Another challenge was making the chatbot recognize questions regardless of uppercase and lowercase letters. I worked on the matching logic so that the chatbot could compare questions without depending on their capitalization. I also included alternative questions to allow different wording.

I also had to make sure the chatbot handled questions that were not included in its database. I added a fallback response so users would receive a message instead of having the chatbot return nothing.

For Module 13B, I worked on making the chatbot appear automatically after a visitor spends 10 seconds on the webpage.