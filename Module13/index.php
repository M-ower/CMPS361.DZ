
<?php
// Module 13B - AutoKnowledge Chatbot
// Main webpage with automatic chatbot popup.
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>AutoKnowledge | Automotive Chatbot</title>

    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="page-container">

        <header class="site-header">
            <div class="brand">
                <div class="brand-icon">A</div>
                <div>
                    <h1>AutoKnowledge</h1>
                    <p>Automotive Knowledge Assistant</p>
                </div>
            </div>

            <div class="status-indicator">
                <span class="status-dot"></span>
                Knowledge Base Online
            </div>
        </header>

        <main class="main-content">

            <section class="intro-section">
                <p class="eyebrow">YOUR AUTOMOTIVE KNOWLEDGE CENTER</p>

                <h2>Explore the World of Automobiles</h2>

                <p>
                    Have a question about cars, engines, automotive history,
                    or vehicle technology? Ask AutoKnowledge and explore
                    our automotive knowledge base.
                </p>
            </section>

            <section class="information-section">
                <h3>Learn More About Automobiles</h3>

                <p>
                    Explore automotive history, discover how engines work,
                    and learn about modern vehicle technology.
                    AutoKnowledge is here to help answer your questions.
                </p>

                <p>
                    Our automotive knowledge assistant will automatically
                    appear after you have spent a few seconds on this page.
                </p>
            </section>

        </main>

        <footer class="site-footer">
            <p>
                AutoKnowledge &copy; <?php echo date('Y'); ?>
                | CMPS361 Module 13B
            </p>

            <p>Built with PHP, PostgreSQL, HTML, CSS, and JavaScript.</p>
        </footer>

    </div>

    <!-- Floating chatbot popup -->
    <section
        class="chat-popup"
        id="chatPopup"
        role="dialog"
        aria-label="AutoKnowledge Chatbot"
        aria-hidden="true"
        hidden
    >

        <div class="chat-container">

            <div class="chat-header">

                <div class="bot-profile">
                    <div class="bot-avatar">A</div>

                    <div>
                        <h3>AutoKnowledge Assistant</h3>
                        <p>Ready to answer your questions</p>
                    </div>
                </div>

                <div class="popup-header-actions">
                    <span class="online-label">ONLINE</span>

                    <button
                        type="button"
                        class="popup-close-button"
                        id="closeChatButton"
                        aria-label="Close chatbot"
                    >
                        &times;
                    </button>
                </div>

            </div>

            <div
                class="chat-messages"
                id="chatMessages"
                aria-live="polite"
                aria-label="Chat conversation"
            >

                <div class="message bot-message">

                    <div class="message-avatar">A</div>

                    <div class="message-content">

                        <span class="sender-name">AutoKnowledge</span>

                        <div class="message-bubble">
                            Welcome to AutoKnowledge! I'm here to help
                            you learn about automobiles, car history,
                            engines, and vehicle technology.

                            <br><br>

                            What would you like to know today?
                        </div>

                        <span class="message-time">Just now</span>

                    </div>

                </div>

            </div>

            <div class="suggestions-section">
                <p>TRY ASKING</p>

                <div class="suggestion-buttons">

                    <button
                        type="button"
                        class="suggestion-button"
                        data-question="Who founded Ford Motor Company?"
                    >
                        Who founded Ford?
                    </button>

                    <button
                        type="button"
                        class="suggestion-button"
                        data-question="What is horsepower?"
                    >
                        What is horsepower?
                    </button>

                    <button
                        type="button"
                        class="suggestion-button"
                        data-question="What is a hybrid vehicle?"
                    >
                        What is a hybrid car?
                    </button>

                </div>
            </div>

            <form class="chat-input-area" id="chatForm">

                <label for="userInput" class="visually-hidden">
                    Enter your automotive question
                </label>

                <input
                    type="text"
                    id="userInput"
                    name="question"
                    placeholder="Ask me anything about automobiles..."
                    maxlength="255"
                    autocomplete="off"
                    required
                >

                <button type="submit" id="sendButton">
                    Send
                    <span aria-hidden="true">&#10148;</span>
                </button>

            </form>

            <p class="input-note">
                AutoKnowledge provides answers based on its predefined
                automotive knowledge database.
            </p>

        </div>

    </section>

    <!-- Floating button to reopen the chatbot -->
    <button
        type="button"
        class="chat-launcher"
        id="chatLauncher"
        aria-label="Open AutoKnowledge chatbot"
        aria-controls="chatPopup"
        aria-expanded="false"
    >
        <span aria-hidden="true">&#128172;</span>
        <span>Ask AutoKnowledge</span>
    </button>

    <script src="js/chatbot.js"></script>

</body>
</html>
