\# AutoKnowledge – Automotive Knowledge Chatbot



\## 1. Project Description



AutoKnowledge is a knowledge-based chatbot that answers questions about automobiles, automotive history, engines, and vehicle technology.



The purpose of this project is to create a simple chatbot that allows users to ask questions through a web interface and receive answers from a predefined automotive knowledge database.



Users can type their questions or select one of the suggested questions. The chatbot checks the question against its stored knowledge and displays the matching answer. If it cannot find an answer, it provides a fallback response asking the user to try another automotive-related question.



\## 2. Technology Stack



The following technologies were used to build AutoKnowledge:



\- \*\*HTML:\*\* Creates the chatbot webpage and its structure.

\- \*\*CSS:\*\* Handles the design, colors, layout, and responsive appearance.

\- \*\*JavaScript:\*\* Handles user interactions and sends questions to the backend.

\- \*\*PHP:\*\* Processes questions and retrieves answers from the database.

\- \*\*PostgreSQL:\*\* Stores the predefined questions, answers, and alternative questions.

\- \*\*PDO:\*\* Connects PHP to the PostgreSQL database.



\## 3. Predefined Questions and Answers



AutoKnowledge currently supports 12 predefined questions.



\### 1. Who founded Ford Motor Company?



Henry Ford founded Ford Motor Company in 1903 with several business partners and investors.



\### 2. When was the Ford Mustang introduced?



The Ford Mustang was introduced to the public in April 1964 and became one of the most recognizable American sports cars.



\### 3. What was the first automobile?



Karl Benz developed the Benz Patent-Motorwagen in the 1880s. It is widely recognized as the first practical automobile powered by an internal combustion engine.



\### 4. What is horsepower?



Horsepower is a unit used to measure engine power. It describes how quickly an engine can perform work.



\### 5. What is torque?



Torque is a measure of rotational force. In a vehicle, engine torque helps determine how strongly the engine can turn the wheels.



\### 6. What is the difference between AWD and 4WD?



All-Wheel Drive (AWD) generally distributes power to all four wheels automatically. Four-Wheel Drive (4WD) is commonly designed for off-road conditions and may allow the driver to select when four-wheel drive is engaged.



\### 7. What is a hybrid vehicle?



A hybrid vehicle uses both an internal combustion engine and an electric motor to help power the vehicle.



\### 8. What is an electric vehicle?



An electric vehicle (EV) uses an electric motor powered by electricity stored in a rechargeable battery instead of relying on a traditional gasoline engine.



\### 9. When was the Chevrolet Corvette introduced?



The Chevrolet Corvette was introduced in 1953. It became one of the most famous American sports cars.



\### 10. What does ABS mean in a car?



ABS stands for Anti-lock Braking System. It helps prevent the wheels from locking during hard braking, allowing the driver to maintain better steering control.



\### 11. What is the purpose of engine oil?



Engine oil lubricates moving engine parts, reduces friction, helps control heat, and protects the engine from wear.



\### 12. What is a VIN number?



VIN stands for Vehicle Identification Number. It is a unique 17-character code used to identify modern vehicles.



\## 4. Main Features



\- Displays a welcome message when the webpage loads.

\- Allows users to enter questions through a text box.

\- Includes a Send button to submit questions.

\- Displays the conversation in a chat window.

\- Provides suggested questions users can select.

\- Uses case-insensitive question matching.

\- Supports alternative question wording stored in the database.

\- Provides a fallback response when a question is not recognized.

\- Uses PostgreSQL to store the chatbot's knowledge.

\- Includes a responsive interface with a dark automotive-themed design.



\## 5. Challenges Faced and How I Overcame Them



One of the challenges I faced was connecting PHP to PostgreSQL. I had to configure the database connection and make sure PHP could communicate with the database correctly. I used PDO and environment variables to establish the connection without placing my database password directly in the source code.



Another challenge was making the chatbot recognize questions regardless of uppercase and lowercase letters. I worked on the matching logic so that the chatbot could compare questions without depending on their capitalization. I also included alternative questions to allow different wording.



I also had to make sure the chatbot handled questions that were not included in its database. I added a fallback response so users would receive a message instead of having the chatbot return nothing.



Finally, I connected the frontend to the PHP backend using JavaScript. This allowed users to submit questions and receive answers without having to reload the webpage.



\## 6. Project Folder Structure



```text

Module13/

│

├── css/

│   └── style.css

│

├── database/

│   └── schema.sql

│

├── js/

│   └── chatbot.js

│

├── chatbot.php

├── conn.php

├── index.php

└── README.md

```



\## 7. How to Run the Application



\### Requirements



\- PHP with PDO and PostgreSQL extensions enabled.

\- PostgreSQL database server.

\- A web browser.



\### Step 1: Create the database



Create a PostgreSQL database named:



```sql

CREATE DATABASE chatbotdb;

```



\### Step 2: Set up the database schema



Run the SQL file to create the chatbot knowledge table and insert the predefined questions and answers:



```powershell

psql -h localhost -p 5438 -U postgres -d chatbotdb -f database/schema.sql

```



Adjust the port and database settings if your PostgreSQL installation uses different values.



\### Step 3: Configure database environment variables



Set the database connection information in PowerShell:



```powershell

$env:CHATBOT\_DB\_HOST = "localhost"

$env:CHATBOT\_DB\_PORT = "5438"

$env:CHATBOT\_DB\_NAME = "chatbotdb"

$env:CHATBOT\_DB\_USER = "postgres"



$securePassword = Read-Host "Enter PostgreSQL password" -AsSecureString

$env:CHATBOT\_DB\_PASSWORD = \[System.Net.NetworkCredential]::new("", $securePassword).Password

```



Enter your own PostgreSQL password when prompted.



\### Step 4: Start the PHP server



From the Module13 project folder, run:



```powershell

php -S localhost:8000

```



\### Step 5: Open the chatbot



Open a browser and visit:



```text

http://localhost:8000/

```



You can now start asking AutoKnowledge questions.



\## 8. Conclusion



Building AutoKnowledge gave me an opportunity to work with PHP, JavaScript, CSS, and PostgreSQL in one application. I learned how to connect a frontend to a backend, store information in a database, retrieve answers based on user input, and handle questions that the chatbot does not recognize.



The final application provides a simple way for users to learn about automotive history, engines, and vehicle technology through a chatbot interface.
