<?php
/**
 * AQWA - API Statistiques
 * Récupère les statistiques pour la page d'accueil
 */

session_start();
require_once '../core/database.php';

header('Content-Type: application/json');

$action = $_GET['action'] ?? '';

switch ($action) {
    
    // Récupérer toutes les statistiques
    case 'get_all_stats':
        $stats = [];
        
        // 1. Nombre de tests violentomètre effectués
        $sql = "SELECT COUNT(*) as total FROM violentometre_resultats";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $stats['tests_effectues'] = (int)$row['total'];
        
        // 2. Nombre de coffre-forts créés (comptes avec accès vault)
        $sql = "SELECT COUNT(DISTINCT compte_id) as total FROM comptes_vault WHERE compte_id IS NOT NULL";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $stats['coffres_forts_crees'] = (int)$row['total'];
        
        // 3. Nombre de personnes ayant consulté la carte (sessions uniques)
        $sql = "SELECT COUNT(DISTINCT session_visiteur_id) as total FROM ressources_consultations WHERE session_visiteur_id IS NOT NULL";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $stats['personnes_aidees'] = (int)$row['total'];
        
        echo json_encode(['success' => true, 'stats' => $stats]);
        break;
    
    // Récupérer uniquement le nombre de tests violentomètre
    case 'get_tests_count':
        $sql = "SELECT COUNT(*) as total FROM violentometre_resultats";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $count = (int)$row['total'];
        
        echo json_encode(['success' => true, 'count' => $count]);
        break;
    
    // Récupérer uniquement le nombre de coffre-forts
    case 'get_vaults_count':
        $sql = "SELECT COUNT(DISTINCT compte_id) as total FROM comptes_vault WHERE compte_id IS NOT NULL";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $count = (int)$row['total'];
        
        echo json_encode(['success' => true, 'count' => $count]);
        break;
    
    // Récupérer uniquement le nombre de consultations carte
    case 'get_map_consultations':
        $sql = "SELECT COUNT(DISTINCT session_visiteur_id) as total FROM ressources_consultations WHERE session_visiteur_id IS NOT NULL";
        $result = mysqli_query($conn, $sql);
        $row = mysqli_fetch_assoc($result);
        $count = (int)$row['total'];
        
        echo json_encode(['success' => true, 'count' => $count]);
        break;
    
    // Récupérer les témoignages approuvés
    case 'get_testimonials':
        $limit = isset($_GET['limit']) ? (int)$_GET['limit'] : 6;
        
        $sql = "SELECT temoignage_id, texte, date_soumission, est_anonyme 
                FROM temoignages_visiteurs 
                WHERE statut = 'APPROUVE' 
                ORDER BY date_soumission DESC 
                LIMIT ?";
        
        $stmt = mysqli_prepare($conn, $sql);
        mysqli_stmt_bind_param($stmt, "i", $limit);
        mysqli_stmt_execute($stmt);
        $result = mysqli_stmt_get_result($stmt);
        
        $testimonials = [];
        while ($row = mysqli_fetch_assoc($result)) {
            // Nettoyer le texte (enlever les métadonnées si présentes)
            $texte = $row['texte'];
            // Supprimer les métadonnées au début du texte
            $texte = preg_replace('/^\[METADATA[^\]]*\][\s\r\n]*/', '', $texte);
            // Nettoyer les espaces et sauts de ligne au début
            $texte = preg_replace('/^[\s\r\n]+/', '', $texte);
            
            // Limiter la longueur pour l'affichage
            if (strlen($texte) > 150) {
                $texte = substr($texte, 0, 147) . '...';
            }
            
            $testimonials[] = [
                'id' => $row['temoignage_id'],
                'text' => $texte,
                'date' => date('d/m/Y', strtotime($row['date_soumission'])),
                'anonymous' => (bool)$row['est_anonyme']
            ];
        }
        
        mysqli_stmt_close($stmt);
        echo json_encode(['success' => true, 'testimonials' => $testimonials]);
        break;
    
    // Récupérer les ressources récentes
    case 'get_recent_resources':
        $limit = isset($_GET['limit']) ? (int)$_GET['limit'] : 3;
        
        $sql = "SELECT ressource_id, nom, type, ville, gouvernorat, date_ajout 
                FROM ressources 
                WHERE statut = 'PUBLIE' 
                ORDER BY date_ajout DESC 
                LIMIT ?";
        
        $stmt = mysqli_prepare($conn, $sql);
        mysqli_stmt_bind_param($stmt, "i", $limit);
        mysqli_stmt_execute($stmt);
        $result = mysqli_stmt_get_result($stmt);
        
        $resources = [];
        while ($row = mysqli_fetch_assoc($result)) {
            $resources[] = [
                'id' => $row['ressource_id'],
                'name' => $row['nom'],
                'type' => $row['type'],
                'city' => $row['ville'],
                'governorate' => $row['gouvernorat'],
                'date' => date('d/m/Y', strtotime($row['date_ajout']))
            ];
        }
        
        mysqli_stmt_close($stmt);
        echo json_encode(['success' => true, 'resources' => $resources]);
        break;
    
    default:
        echo json_encode(['success' => false, 'error' => 'Action non reconnue']);
}

mysqli_close($conn);
