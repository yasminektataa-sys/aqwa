<?php
/**
 * AQWA - API Carte Interactive
 * Gère les consultations des ressources (recherche, filtres, logs)
 *
 * Changements (janvier 2026) :
 * - Statut unifié : toutes les requêtes utilisent statut = 'PUBLIE'
 * - Recherche et filtres côté serveur (type, search, gouvernorat, ville, with_coords)
 * - Paramètre limit (défaut 300, max 500) pour éviter surcharge
 * - Sécurisation inputs (trim) et préparations systématiques
 */


session_start();
require_once '../core/database.php';

header('Content-Type: application/json');

$input = json_decode(file_get_contents('php://input'), true);
$action = $input['action'] ?? $_GET['action'] ?? '';

switch ($action) {
    
    // Logger une consultation
    case 'log_consultation':
        $ressource_id = (int)($input['ressource_id'] ?? 0);
        $consultation_action = $input['consultation_action'] ?? 'view';
        $session_visiteur_id = $_SESSION['session_visiteur_id'] ?? null;
        
        if (!$ressource_id) {
            echo json_encode(['success' => false, 'error' => 'ID ressource requis']);
            break;
        }
        
        // Créer session si nécessaire
        if (!$session_visiteur_id) {
            $session_visiteur_id = bin2hex(random_bytes(16));
            $_SESSION['session_visiteur_id'] = $session_visiteur_id;
        }
        
        $sql = "INSERT INTO ressources_consultations (ressource_id, session_visiteur_id, action, date_consultation) 
                VALUES (?, ?, ?, NOW())";
        
        $stmt = mysqli_prepare($conn, $sql);
        mysqli_stmt_bind_param($stmt, "iss", $ressource_id, $session_visiteur_id, $consultation_action);
        
        if (mysqli_stmt_execute($stmt)) {
            mysqli_stmt_close($stmt);
            echo json_encode(['success' => true]);
        } else {
            mysqli_stmt_close($stmt);
            echo json_encode(['success' => false, 'error' => 'Erreur lors de l\'enregistrement']);
        }
        break;
    
    // Récupérer les ressources (avec filtres optionnels)
    case 'get_ressources':
        // Inputs GET
        // Changement 2026-01 : sécuriser/borner les entrées
        $type = isset($_GET['type']) ? trim($_GET['type']) : '';
        $search = isset($_GET['search']) ? trim($_GET['search']) : '';
        $gouvernorat = isset($_GET['gouvernorat']) ? trim($_GET['gouvernorat']) : '';
        $ville = isset($_GET['ville']) ? trim($_GET['ville']) : '';
        $with_coords = ($_GET['with_coords'] ?? '') === '1';
        $limitParam = isset($_GET['limit']) ? (int)$_GET['limit'] : 300;
        $limit = max(1, min($limitParam, 500)); // défaut 300, max 500

        $where = ["statut = 'PUBLIE'"];
        $params = [];
        $bindTypes = '';

        if ($type && $type !== 'tous') {
            $where[] = "type = ?";
            $params[] = $type;
            $bindTypes .= 's';
        }

        if ($gouvernorat) {
            $where[] = "gouvernorat = ?";
            $params[] = $gouvernorat;
            $bindTypes .= 's';
        }

        if ($ville) {
            $where[] = "ville = ?";
            $params[] = $ville;
            $bindTypes .= 's';
        }

        if ($search) {
            $where[] = "(nom LIKE ? OR ville LIKE ? OR gouvernorat LIKE ? OR adresse LIKE ? OR description LIKE ?)";
            $searchParam = '%' . $search . '%';
            $params = array_merge($params, [$searchParam, $searchParam, $searchParam, $searchParam, $searchParam]);
            $bindTypes .= 'sssss';
        }

        if ($with_coords) {
            $where[] = "(latitude IS NOT NULL AND latitude <> '' AND longitude IS NOT NULL AND longitude <> '')";
        }

        $sql = "SELECT * FROM ressources WHERE " . implode(' AND ', $where) . " ORDER BY nom LIMIT ?";

        if ($stmt = mysqli_prepare($conn, $sql)) {
            // Ajouter le limit en fin de liste de bindings
            $params[] = $limit;
            $bindTypes .= 'i';
            if (!empty($params)) {
                mysqli_stmt_bind_param($stmt, $bindTypes, ...$params);
            }
            mysqli_stmt_execute($stmt);
            $result = mysqli_stmt_get_result($stmt);
        } else {
            echo json_encode(['success' => false, 'error' => 'Erreur préparation requête']);
            break;
        }

        $ressources = [];
        if ($result) {
            while ($row = mysqli_fetch_assoc($result)) {
                $ressources[] = $row;
            }
            echo json_encode(['success' => true, 'ressources' => $ressources]);
        } else {
            echo json_encode(['success' => false, 'error' => 'Erreur lors de la récupération']);
        }
        break;
    
    // Récupérer une ressource par ID
    case 'get_ressource':
        $id = (int)($_GET['id'] ?? 0);
        
        if (!$id) {
            echo json_encode(['success' => false, 'error' => 'ID requis']);
            break;
        }
        
        $sql = "SELECT * FROM ressources WHERE ressource_id = ? AND statut = 'PUBLIE'";
        $stmt = mysqli_prepare($conn, $sql);
        mysqli_stmt_bind_param($stmt, "i", $id);
        mysqli_stmt_execute($stmt);
        $result = mysqli_stmt_get_result($stmt);
        $ressource = mysqli_fetch_assoc($result);
        mysqli_stmt_close($stmt);
        
        if ($ressource) {
            echo json_encode(['success' => true, 'ressource' => $ressource]);
        } else {
            echo json_encode(['success' => false, 'error' => 'Ressource non trouvée']);
        }
        break;
    
    default:
        echo json_encode(['success' => false, 'error' => 'Action non reconnue']);
}

mysqli_close($conn);