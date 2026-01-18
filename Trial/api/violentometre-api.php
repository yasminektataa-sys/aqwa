<?php
/**
 * AQWA - API Violentomètre
 * Gère la sauvegarde des résultats
 */

session_start();

require_once '../core/database.php';

header('Content-Type: application/json');

$action = $_POST['action'] ?? $_GET['action'] ?? '';

switch ($action) {
    
    // Récupérer les questions actives
    case 'get_questions':
        $sql = "SELECT question_id, question_texte, description, type_violence, ordre, poids, reponses_json 
                FROM violentometre_questions 
                WHERE est_active = 1 
                ORDER BY ordre ASC";
        
        $result = mysqli_query($conn, $sql);
        $questions = [];
        
        while ($row = mysqli_fetch_assoc($result)) {
            $questions[] = [
                'id' => (int)$row['question_id'],
                'text' => $row['question_texte'],
                'description' => $row['description'],
                'zone' => $row['type_violence'],
                'ordre' => (int)$row['ordre'],
                'poids' => (int)$row['poids'],
                'reponses' => json_decode($row['reponses_json'], true)
            ];
        }
        
        echo json_encode(['success' => true, 'questions' => $questions]);
        break;
    
    // Sauvegarder les résultats
    case 'save_result':
        $input = json_decode(file_get_contents('php://input'), true);
        
        if (!$input) {
            echo json_encode(['success' => false, 'error' => 'Données invalides']);
            break;
        }
        
        $compte_id = $_SESSION['compte_id'] ?? null;
        $session_visiteur_id = $_SESSION['session_visiteur_id'] ?? null;
        
        // Créer un session_visiteur_id si nécessaire
        if (!$session_visiteur_id) {
            $session_visiteur_id = bin2hex(random_bytes(16));
            $_SESSION['session_visiteur_id'] = $session_visiteur_id;
        }
        
        $mode = $input['mode'] ?? 'standard';
        $score_total = (int)($input['scoreTotal'] ?? 0);
        $niveau = $input['niveau'] ?? 'vert';
        $reponses_json = json_encode($input['reponses'] ?? []);
        
        $sql = "INSERT INTO violentometre_resultats 
                (compte_id, session_visiteur_id, mode, score_total, niveau, reponses_json, date_evaluation) 
                VALUES (?, ?, ?, ?, ?, ?, NOW())";
        
        $stmt = mysqli_prepare($conn, $sql);
        mysqli_stmt_bind_param($stmt, "sssiss", $compte_id, $session_visiteur_id, $mode, $score_total, $niveau, $reponses_json);
        
        if (mysqli_stmt_execute($stmt)) {
            $resultat_id = mysqli_insert_id($conn);
            mysqli_stmt_close($stmt);
            echo json_encode(['success' => true, 'resultat_id' => $resultat_id]);
        } else {
            mysqli_stmt_close($stmt);
            echo json_encode(['success' => false, 'error' => 'Erreur lors de la sauvegarde']);
        }
        break;
    
    // Récupérer un résultat par ID
    case 'get_result':
        $resultat_id = (int)($_GET['id'] ?? 0);
        $session_visiteur_id = $_SESSION['session_visiteur_id'] ?? null;
        $compte_id = $_SESSION['compte_id'] ?? null;
        
        // Sécurité : on ne peut récupérer que ses propres résultats
        $sql = "SELECT * FROM violentometre_resultats 
                WHERE resultat_id = ? 
                AND (session_visiteur_id = ? OR compte_id = ?)";
        
        $stmt = mysqli_prepare($conn, $sql);
        mysqli_stmt_bind_param($stmt, "iss", $resultat_id, $session_visiteur_id, $compte_id);
        mysqli_stmt_execute($stmt);
        $result = mysqli_stmt_get_result($stmt);
        $resultat = mysqli_fetch_assoc($result);
        mysqli_stmt_close($stmt);
        
        if ($resultat) {
            echo json_encode([
                'success' => true,
                'result' => [
                    'id' => $resultat['resultat_id'],
                    'scoreTotal' => (int)$resultat['score_total'],
                    'niveau' => $resultat['niveau'],
                    'reponses' => json_decode($resultat['reponses_json'], true),
                    'date' => $resultat['date_evaluation']
                ]
            ]);
        } else {
            echo json_encode(['success' => false, 'error' => 'Résultat non trouvé']);
        }
        break;
    
    default:
        echo json_encode(['success' => false, 'error' => 'Action non reconnue']);
}

mysqli_close($conn);