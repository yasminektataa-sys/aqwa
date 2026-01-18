<?php
/**
 * AQWA - API Coffre-fort
 * Gère les requêtes AJAX pour le coffre-fort
 */

session_start();

require_once '../core/database.php';
require_once '../functions/vault-functions.php';

// Vérifier l'authentification
if (!isset($_SESSION['vault_compte_id'])) {
    http_response_code(401);
    echo json_encode(['success' => false, 'error' => 'Non authentifié']);
    exit;
}

$compte_id = $_SESSION['vault_compte_id'];
$action = $_POST['action'] ?? $_GET['action'] ?? '';

header('Content-Type: application/json');

switch ($action) {
    
    // Récupérer les éléments
    case 'get_elements':
        $filter = $_GET['filter'] ?? 'tous';
        $elements = getVaultElements($conn, $compte_id, $filter);
        
        // Formater pour le frontend
        $formatted = array_map(function($el) {
            return [
                'id' => $el['element_id'],
                'name' => $el['titre'] . ($el['fichier_extension'] ? '.' . $el['fichier_extension'] : ''),
                'date' => date('d/m/Y', strtotime($el['date_creation'])),
                'type' => strtolower($el['type_element']) . 's', // photos, videos, etc.
                'badge' => ucfirst(strtolower($el['type_element'])),
                'content' => $el['contenu_chiffre'],
                'hasFile' => !empty($el['fichier_chemin']),
                'fileSize' => $el['fichier_taille'] ? formatFileSize($el['fichier_taille']) : null
            ];
        }, $elements);
        
        echo json_encode(['success' => true, 'elements' => $formatted]);
        break;
    
    // Récupérer les stats
    case 'get_stats':
        $count = countVaultElements($conn, $compte_id);
        $storage = getStorageUsed($conn, $compte_id);
        $lastActivity = getLastActivity($conn, $compte_id);
        $storagePercent = round(($storage / VAULT_MAX_STORAGE) * 100);
        
        echo json_encode([
            'success' => true,
            'stats' => [
                'count' => $count,
                'lastActivity' => $lastActivity,
                'storagePercent' => $storagePercent . '%',
                'storageUsed' => formatFileSize($storage),
                'storageMax' => formatFileSize(VAULT_MAX_STORAGE)
            ]
        ]);
        break;
    
    // Ajouter une note
    case 'add_note':
        $titre = trim($_POST['titre'] ?? '');
        $contenu = trim($_POST['contenu'] ?? '');
        
        if (empty($titre) || empty($contenu)) {
            echo json_encode(['success' => false, 'error' => 'Titre et contenu requis']);
            break;
        }
        
        $element_id = addNote($conn, $compte_id, $titre, $contenu);
        
        if ($element_id) {
            echo json_encode(['success' => true, 'element_id' => $element_id]);
        } else {
            echo json_encode(['success' => false, 'error' => 'Erreur lors de l\'ajout']);
        }
        break;
    
    // Ajouter un fichier
    case 'add_file':
        if (!isset($_FILES['file'])) {
            echo json_encode(['success' => false, 'error' => 'Aucun fichier reçu']);
            break;
        }
        
        $result = addFile($conn, $compte_id, $_FILES['file']);
        echo json_encode($result);
        break;
    
    // Récupérer un élément
    case 'get_element':
        $element_id = intval($_GET['id'] ?? 0);
        $element = getVaultElement($conn, $element_id, $compte_id);
        
        if ($element) {
            echo json_encode([
                'success' => true,
                'element' => [
                    'id' => $element['element_id'],
                    'name' => $element['titre'] . ($element['fichier_extension'] ? '.' . $element['fichier_extension'] : ''),
                    'date' => date('d/m/Y', strtotime($element['date_creation'])),
                    'type' => strtolower($element['type_element']) . 's',
                    'content' => $element['contenu_chiffre'],
                    'hasFile' => !empty($element['fichier_chemin']),
                    'fileSize' => $element['fichier_taille'] ? formatFileSize($element['fichier_taille']) : null,
                    'mimeType' => $element['fichier_extension'] ? getMimeType($element['fichier_extension']) : null
                ]
            ]);
        } else {
            echo json_encode(['success' => false, 'error' => 'Élément non trouvé']);
        }
        break;
    
    // Supprimer un élément
    case 'delete_element':
        $element_id = intval($_POST['id'] ?? 0);
        $result = deleteVaultElement($conn, $element_id, $compte_id);
        echo json_encode($result);
        break;
    
    // Télécharger un fichier
    case 'download':
        $element_id = intval($_GET['id'] ?? 0);
        $element = getVaultElement($conn, $element_id, $compte_id);
        
        if (!$element || !$element['fichier_chemin']) {
            http_response_code(404);
            echo json_encode(['success' => false, 'error' => 'Fichier non trouvé']);
            break;
        }
        
        $file_path = VAULT_UPLOAD_PATH . $element['fichier_chemin'];
        
        if (!file_exists($file_path)) {
            http_response_code(404);
            echo json_encode(['success' => false, 'error' => 'Fichier non trouvé sur le serveur']);
            break;
        }
        
        // Lire le contenu
        $content = file_get_contents($file_path);
        
        // Déchiffrer si nécessaire
        if ($element['est_chiffre'] == 1) {
            $key = $_SESSION['vault_key'] ?? null;
            if ($key) {
                // decryptVaultData attend l'input au format base64_encode(iv . encrypted), ce qui est le cas ici
                $decrypted = decryptVaultData($content, $key);
                if ($decrypted !== false) {
                    $content = $decrypted;
                } else {
                    http_response_code(500);
                    echo json_encode(['success' => false, 'error' => 'Erreur de déchiffrement']);
                    break;
                }
            } else {
                http_response_code(403);
                echo json_encode(['success' => false, 'error' => 'Clé de chiffrement manquante']);
                break;
            }
        }
        
        // Envoyer le fichier
        header('Content-Type: application/octet-stream');
        header('Content-Disposition: attachment; filename="' . $element['fichier_nom_original'] . '"');
        header('Content-Length: ' . strlen($content)); // Taille réelle du contenu déchiffré
        echo $content;
        exit;
    
    // Prévisualiser un fichier (pour les images)
    case 'preview':
        $element_id = intval($_GET['id'] ?? 0);
        $element = getVaultElement($conn, $element_id, $compte_id);
        
        if (!$element || !$element['fichier_chemin']) {
            http_response_code(404);
            exit;
        }
        
        $file_path = VAULT_UPLOAD_PATH . $element['fichier_chemin'];
        
        if (!file_exists($file_path)) {
            http_response_code(404);
            exit;
        }
        
        // Lire le contenu
        $content = file_get_contents($file_path);
        
        // Déchiffrer si nécessaire
        if ($element['est_chiffre'] == 1) {
            $key = $_SESSION['vault_key'] ?? null;
            if ($key) {
                $decrypted = decryptVaultData($content, $key);
                if ($decrypted !== false) {
                    $content = $decrypted;
                } else {
                     // En cas d'erreur de déchiffrement pour une image, on peut soit exit soit envoyer une image par défaut
                     http_response_code(500);
                     exit;
                }
            } else {
                http_response_code(403);
                exit;
            }
        }
        
        $mime = getMimeType($element['fichier_extension']);
        header('Content-Type: ' . $mime);
        header('Content-Length: ' . strlen($content));
        echo $content;
        exit;
    
    default:
        echo json_encode(['success' => false, 'error' => 'Action non reconnue']);
}

/**
 * Obtenir le type MIME à partir de l'extension
 */
function getMimeType($extension) {
    $mimes = [
        'jpg' => 'image/jpeg',
        'jpeg' => 'image/jpeg',
        'png' => 'image/png',
        'gif' => 'image/gif',
        'webp' => 'image/webp',
        'pdf' => 'application/pdf',
        'mp3' => 'audio/mpeg',
        'wav' => 'audio/wav',
        'mp4' => 'video/mp4',
        'webm' => 'video/webm',
        'doc' => 'application/msword',
        'docx' => 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'txt' => 'text/plain'
    ];
    
    return $mimes[strtolower($extension)] ?? 'application/octet-stream';
}

mysqli_close($conn);