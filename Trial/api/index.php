<?php
/**
 * AQWA - API Index
 * Documentation des endpoints API
 */

header('Content-Type: application/json');

echo json_encode([
    'name' => 'AQWA API',
    'version' => '1.0.0',
    'endpoints' => [
        'carte-api.php' => [
            'description' => 'API pour la carte interactive des ressources',
            'actions' => ['get_ressources', 'get_ressource', 'log_consultation']
        ],
        'vault-api.php' => [
            'description' => 'API pour le coffre-fort numérique',
            'actions' => ['get_elements', 'get_element', 'add_note', 'add_file', 'delete_element', 'download', 'preview', 'get_stats']
        ],
        'violentometre-api.php' => [
            'description' => 'API pour le violentomètre',
            'actions' => ['get_questions', 'save_result', 'get_result']
        ]
    ]
], JSON_PRETTY_PRINT | JSON_UNESCAPED_UNICODE);
