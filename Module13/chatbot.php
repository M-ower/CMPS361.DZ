
<?php
// Module 13 - AutoKnowledge Chatbot
// Backend question processing and database lookup

header('Content-Type: application/json; charset=utf-8');

// Only accept POST requests.
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);

    echo json_encode([
        'success' => false,
        'response' => 'Only POST requests are allowed.'
    ]);

    exit;
}

// Read the JSON request.
$input = json_decode(file_get_contents('php://input'), true);

// Validate the submitted question.
if (!is_array($input) || !isset($input['question'])) {
    http_response_code(400);

    echo json_encode([
        'success' => false,
        'response' => 'Please enter a question.'
    ]);

    exit;
}

$question = trim($input['question']);

if ($question === '') {
    http_response_code(400);

    echo json_encode([
        'success' => false,
        'response' => 'Please enter a question.'
    ]);

    exit;
}

if (strlen($question) > 255) {
    http_response_code(400);

    echo json_encode([
        'success' => false,
        'response' => 'Your question is too long. Please keep it under 255 characters.'
    ]);

    exit;
}

try {
    // Connect to the chatbot database.
    require_once 'conn.php';

    // Match the question or one of its alternative forms.
    // Matching ignores uppercase/lowercase differences,
    // spaces, and punctuation.
    $sql = "
        SELECT question, answer
        FROM chatbot_knowledge
        WHERE
            LOWER(REGEXP_REPLACE(question, '[^a-zA-Z0-9]', '', 'g'))
            =
            LOWER(REGEXP_REPLACE(:question1, '[^a-zA-Z0-9]', '', 'g'))

        OR EXISTS (
            SELECT 1
              FROM unnest(alternative_questions) AS alternatives(alternative)
                WHERE
                LOWER(REGEXP_REPLACE(alternative, '[^a-zA-Z0-9]', '', 'g'))
                =
                LOWER(REGEXP_REPLACE(:question2, '[^a-zA-Z0-9]', '', 'g'))
        )

        LIMIT 1
    ";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        ':question1' => $question,
        ':question2' => $question
    ]);

    $result = $stmt->fetch();

    if ($result) {
        echo json_encode([
            'success' => true,
            'matched' => true,
            'question' => $result['question'],
            'response' => $result['answer']
        ]);
    } else {
        // Fallback response for unrecognized questions.
        echo json_encode([
            'success' => true,
            'matched' => false,
            'response' => "I'm sorry, I don't know the answer to that question yet. Please try asking me something about automotive history, vehicles, engines, or car technology."
        ]);
    }

} catch (Throwable $e) {
    // Keep technical errors out of the user-facing response.
    error_log('Chatbot error: ' . $e->getMessage());

    http_response_code(500);

    echo json_encode([
        'success' => false,
        'response' => 'Something went wrong while processing your question. Please try again.'
    ]);
}
