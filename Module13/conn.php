
<?php
// Module 13 - AutoKnowledge Chatbot
// PostgreSQL database connection using PDO

$host = getenv('CHATBOT_DB_HOST');
$port = getenv('CHATBOT_DB_PORT');
$dbname = getenv('CHATBOT_DB_NAME');
$username = getenv('CHATBOT_DB_USER');
$password = getenv('CHATBOT_DB_PASSWORD');

// Make sure all database settings are configured.
if (
    !$host || !$port || !$dbname ||
    !$username || !$password
) {
    throw new RuntimeException(
        'Database configuration is incomplete.'
    );
}

// PostgreSQL connection string.
$dsn = "pgsql:host=$host;port=$port;dbname=$dbname";

try {
    $pdo = new PDO($dsn, $username, $password, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false
    ]);

} catch (PDOException $e) {
    error_log('Database connection failed: ' . $e->getMessage());

    throw new RuntimeException(
        'Unable to connect to the chatbot database.'
    );
}
