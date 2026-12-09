
// Module 13 - AutoKnowledge Chatbot
// Handles chat messages and communication with the PHP backend.

const chatForm = document.getElementById("chatForm");
const userInput = document.getElementById("userInput");
const chatMessages = document.getElementById("chatMessages");
const sendButton = document.getElementById("sendButton");
const suggestionButtons = document.querySelectorAll(".suggestion-button");

// Add a message to the chat window.
function addMessage(message, sender) {
    const messageElement = document.createElement("div");
    messageElement.classList.add("message", `${sender}-message`);

    const bubble = document.createElement("div");
    bubble.classList.add("message-bubble");
    bubble.textContent = message;

    messageElement.appendChild(bubble);
    chatMessages.appendChild(messageElement);

    chatMessages.scrollTop = chatMessages.scrollHeight;
}

// Display a temporary loading message.
function showTypingIndicator() {
    const typingElement = document.createElement("div");
    typingElement.classList.add("message", "assistant-message");
    typingElement.id = "typingIndicator";

    const bubble = document.createElement("div");
    bubble.classList.add("message-bubble", "typing-indicator");
    bubble.textContent = "AutoKnowledge is thinking...";

    typingElement.appendChild(bubble);
    chatMessages.appendChild(typingElement);

    chatMessages.scrollTop = chatMessages.scrollHeight;
}

// Remove the loading message.
function removeTypingIndicator() {
    const typingIndicator = document.getElementById("typingIndicator");

    if (typingIndicator) {
        typingIndicator.remove();
    }
}

// Send a question to the PHP backend.
async function sendQuestion(question) {
    const cleanedQuestion = question.trim();

    if (!cleanedQuestion) {
        return;
    }

    if (sendButton.disabled) {
        return;
    }

    addMessage(cleanedQuestion, "user");

    userInput.value = "";
    sendButton.disabled = true;
    showTypingIndicator();

    try {
        const response = await fetch("chatbot.php", {
            method: "POST",
            headers: {
                "Content-Type": "application/json"
            },
            body: JSON.stringify({
                question: cleanedQuestion
            })
        });

        const data = await response.json();

        removeTypingIndicator();

        if (data.response) {
            addMessage(data.response, "assistant");
        } else {
            addMessage(
                "I couldn't process that question. Please try again.",
                "assistant"
            );
        }

    } catch (error) {
        removeTypingIndicator();

        console.error("Chatbot request error:", error);

        addMessage(
            "I'm having trouble connecting to the chatbot. Please try again.",
            "assistant"
        );

    } finally {
        sendButton.disabled = false;
        userInput.focus();
    }
}

// Handle the chat form submission.
chatForm.addEventListener("submit", function (event) {
    event.preventDefault();

    sendQuestion(userInput.value);
});

// Handle suggested questions.
suggestionButtons.forEach(function (button) {
    button.addEventListener("click", function () {
        const question = button.dataset.question;

        if (question) {
            sendQuestion(question);
        }
    });
});

// Focus the input when the page loads.
window.addEventListener("load", function () {
    userInput.focus();
});
