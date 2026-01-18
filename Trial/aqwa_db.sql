-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : dim. 18 jan. 2026 à 11:08
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `aqwa_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `admin_logs`
--

CREATE TABLE `admin_logs` (
  `log_id` bigint(20) NOT NULL,
  `admin_id` varchar(36) NOT NULL,
  `action` varchar(50) NOT NULL COMMENT 'Type d''action',
  `entite` varchar(50) DEFAULT NULL COMMENT 'Table concernée',
  `entite_id` varchar(100) DEFAULT NULL COMMENT 'ID de l''entité',
  `details` longtext DEFAULT NULL COMMENT 'Détails JSON',
  `date_action` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Logs des actions admin';

--
-- Déchargement des données de la table `admin_logs`
--

INSERT INTO `admin_logs` (`log_id`, `admin_id`, `action`, `entite`, `entite_id`, `details`, `date_action`) VALUES
(1, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'CONNEXION', 'SESSION', NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/143.0.0.0 Safari\\/537.36\"}', '2026-01-01 23:55:40'),
(2, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'CONNEXION', 'SESSION', NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/143.0.0.0 Safari\\/537.36\"}', '2026-01-02 14:45:17'),
(3, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'CONNEXION', 'SESSION', NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/143.0.0.0 Safari\\/537.36\"}', '2026-01-09 21:10:31'),
(4, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'CONNEXION', 'SESSION', NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/143.0.0.0 Safari\\/537.36\"}', '2026-01-10 12:48:01'),
(5, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'CONNEXION', 'SESSION', NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/144.0.0.0 Safari\\/537.36\"}', '2026-01-17 14:10:03'),
(6, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'CONNEXION', 'SESSION', NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/144.0.0.0 Safari\\/537.36\"}', '2026-01-17 19:42:14'),
(7, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'LECTURE', 'MESSAGE', '1', '[]', '2026-01-17 20:09:56'),
(8, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'CONNEXION', 'SESSION', NULL, '{\"ip\":\"::1\",\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/144.0.0.0 Safari\\/537.36\"}', '2026-01-18 10:44:47'),
(9, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'APPROBATION_TEMOIGNAGE', 'TEMOIGNAGE', '2', '{\"ancien_statut\":\"EN_ATTENTE\",\"nouveau_statut\":\"APPROUVE\",\"notes\":\"\"}', '2026-01-18 10:45:03'),
(10, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'APPROBATION_TEMOIGNAGE', 'TEMOIGNAGE', '3', '{\"ancien_statut\":\"EN_ATTENTE\",\"nouveau_statut\":\"APPROUVE\",\"notes\":\"\"}', '2026-01-18 10:45:10'),
(11, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'APPROBATION_TEMOIGNAGE', 'TEMOIGNAGE', '4', '{\"ancien_statut\":\"EN_ATTENTE\",\"nouveau_statut\":\"APPROUVE\",\"notes\":\"\"}', '2026-01-18 10:45:15');

-- --------------------------------------------------------

--
-- Structure de la table `comptes_admin`
--

CREATE TABLE `comptes_admin` (
  `admin_id` varchar(36) NOT NULL COMMENT 'UUID du compte admin',
  `email` varchar(255) NOT NULL COMMENT 'Email de connexion',
  `mot_de_passe_hash` varchar(255) NOT NULL COMMENT 'Hash bcrypt du mot de passe',
  `nom_complet` varchar(100) NOT NULL COMMENT 'Nom complet de l''admin',
  `role` enum('SUPER','MODO','EDITEUR') NOT NULL DEFAULT 'EDITEUR' COMMENT 'Rôle de l''admin',
  `est_actif` tinyint(1) NOT NULL DEFAULT 1 COMMENT 'Compte actif ou désactivé',
  `date_creation` datetime NOT NULL DEFAULT current_timestamp() COMMENT 'Date de création du compte',
  `dernier_acces` datetime DEFAULT NULL COMMENT 'Date et heure de la dernière connexion'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Comptes administrateurs AQWA';

--
-- Déchargement des données de la table `comptes_admin`
--

INSERT INTO `comptes_admin` (`admin_id`, `email`, `mot_de_passe_hash`, `nom_complet`, `role`, `est_actif`, `date_creation`, `dernier_acces`) VALUES
('e5b12a12-e763-11f0-84c0-d843ae024d24', 'yasminektata@aqwa.tn', '$2y$10$IBv95FJ2E511sU6gSLrmPuY3mTgke7Nv0wNZ6mGHwsyJro291tzFa', 'Yasmine Ktata', 'SUPER', 1, '2026-01-01 23:47:48', '2026-01-18 10:45:15');

-- --------------------------------------------------------

--
-- Structure de la table `comptes_vault`
--

CREATE TABLE `comptes_vault` (
  `compte_id` varchar(36) NOT NULL COMMENT 'UUID du compte vault',
  `session_visiteur_id` varchar(255) DEFAULT NULL,
  `identifiant` varchar(100) DEFAULT NULL,
  `mot_de_passe_hash` varchar(255) DEFAULT NULL,
  `cle_recuperation` varchar(255) DEFAULT NULL,
  `date_creation` datetime NOT NULL DEFAULT current_timestamp(),
  `est_verrouille` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Comptes coffres-forts';

--
-- Déchargement des données de la table `comptes_vault`
--

INSERT INTO `comptes_vault` (`compte_id`, `session_visiteur_id`, `identifiant`, `mot_de_passe_hash`, `cle_recuperation`, `date_creation`, `est_verrouille`) VALUES
('23199aea-e886-4e98-9f1a-6929b04f9b41', NULL, 'Raja', '$2y$10$BdyvSySOrL3Jd0k8Y/XXAO2ykXvYKzSpGISC/SED5n/NMXfsu0kmi', 'f1aaf9d9be9b5fbfa78c8269b908435d', '2026-01-10 19:47:51', 0),
('d302c681-a553-429c-9b88-f9d715045062', NULL, 'Yasmine', '$2y$10$tY4oxD4YJYGpeKXMWuncN.1QA3ZBWCj.wRu0w29Q9676Ocym2p0WG', 'aa8a7694b45bac3e870187f6893f7e2c', '2026-01-09 20:38:19', 0);

-- --------------------------------------------------------

--
-- Structure de la table `contenus`
--

CREATE TABLE `contenus` (
  `contenu_id` int(11) NOT NULL,
  `type` enum('FAQ','GUIDE','TEMOIGNAGE') NOT NULL,
  `categorie` enum('JURIDIQUE','PSYCHOLOGIQUE','MEDICAL','SOCIAL','PREVENTION','AUTRE') DEFAULT NULL,
  `titre` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `contenu_html` text NOT NULL,
  `resume` text DEFAULT NULL,
  `mots_cles` varchar(255) DEFAULT NULL,
  `auteur` varchar(100) DEFAULT NULL,
  `ordre` int(11) DEFAULT NULL,
  `metadata_json` longtext DEFAULT NULL,
  `statut` enum('BROUILLON','PUBLIE','ARCHIVE') NOT NULL DEFAULT 'BROUILLON',
  `date_creation` datetime NOT NULL DEFAULT current_timestamp(),
  `date_modification` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Contenus éditoriaux';

-- --------------------------------------------------------

--
-- Structure de la table `messages_contact`
--

CREATE TABLE `messages_contact` (
  `message_id` int(11) NOT NULL,
  `nom` varchar(100) DEFAULT NULL,
  `prenom` varchar(100) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `sujet` enum('question-generale','demande-information','partenariat-associatif','contribution-projet','suggestion-amelioration','signalement-probleme','demande-ressources','autre') NOT NULL,
  `message` text NOT NULL,
  `profil` enum('victime','benevole','professionnel','association','journaliste','autre') DEFAULT NULL,
  `date_envoi` datetime NOT NULL DEFAULT current_timestamp(),
  `date_lecture` datetime DEFAULT NULL,
  `est_lu` tinyint(1) NOT NULL DEFAULT 0,
  `est_repondu` tinyint(1) NOT NULL DEFAULT 0,
  `date_reponse` datetime DEFAULT NULL,
  `reponse_texte` text DEFAULT NULL,
  `admin_id` varchar(36) DEFAULT NULL COMMENT 'Admin qui a répondu'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Messages de contact';

--
-- Déchargement des données de la table `messages_contact`
--

INSERT INTO `messages_contact` (`message_id`, `nom`, `prenom`, `email`, `telephone`, `sujet`, `message`, `profil`, `date_envoi`, `date_lecture`, `est_lu`, `est_repondu`, `date_reponse`, `reponse_texte`, `admin_id`) VALUES
(1, 'Ktata', 'Yasmine', 'yasminektataa@gmail.com', '28742056', 'question-generale', 'dgfrxdfvdfbd', 'victime', '2026-01-17 19:53:23', '2026-01-17 20:09:56', 1, 0, NULL, NULL, NULL),
(2, 'Ben Salah', 'Nadia', 'nadia.bensalah@example.com', '24112233', 'question-generale', 'Bonjour AQWA, je souhaite comprendre comment accéder rapidement à vos parcours personnalisés.', 'victime', '2026-01-17 20:11:57', NULL, 0, 0, NULL, NULL, NULL),
(3, 'Trabelsi', 'Youssef', 'youssef.trabelsi@example.com', '54887766', 'partenariat-associatif', 'Nous animons un centre d’écoute et aimerions co-organiser un atelier avec AQWA cet été.', 'association', '2026-01-17 20:11:57', NULL, 0, 0, NULL, NULL, NULL),
(4, 'Mansouri', 'Leila', 'leila.mansouri@example.com', '20775544', 'signalement-probleme', 'Une utilisatrice n’arrive pas à valider son témoignage. Pouvez-vous vérifier la page ?', 'professionnel', '2026-01-17 20:11:57', NULL, 0, 0, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `ressources`
--

CREATE TABLE `ressources` (
  `ressource_id` int(11) NOT NULL,
  `nom` varchar(255) NOT NULL,
  `type` enum('URGENCE','ECOUTE','ASSOCIATION','HEBERGEMENT','JURIDIQUE','MEDICAL','PSY') NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `adresse` text DEFAULT NULL,
  `ville` varchar(100) DEFAULT NULL,
  `gouvernorat` varchar(100) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `horaires` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `site_web` varchar(255) DEFAULT NULL,
  `h24` tinyint(1) NOT NULL DEFAULT 0 COMMENT 'Disponible 24h/24',
  `statut` enum('PUBLIE','BROUILLON','ARCHIVE') NOT NULL DEFAULT 'PUBLIE',
  `date_creation` datetime NOT NULL DEFAULT current_timestamp(),
  `date_modification` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Ressources d''aide';

--
-- Déchargement des données de la table `ressources`
--

INSERT INTO `ressources` (`ressource_id`, `nom`, `type`, `telephone`, `email`, `adresse`, `ville`, `gouvernorat`, `latitude`, `longitude`, `horaires`, `description`, `site_web`, `h24`, `statut`, `date_creation`, `date_modification`) VALUES
(101, 'Ligne Verte 1899', 'URGENCE', '1899', NULL, NULL, 'Tunis', 'Tunis', 36.80650000, 10.18150000, '24h/24, 7j/7', 'Ligne d\'écoute nationale gratuite mise en place par le Ministère de la Femme pour l\'écoute et l\'orientation des femmes victimes de violence. Service anonyme et confidentiel accessible depuis tout le territoire tunisien.', 'http://www.sosfemmesviolences.tn', 1, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(102, 'ATFD - Centre d\'écoute Tunis', 'ECOUTE', '71 890 011', 'ecoute@atfd-tunisie.org', '112 Avenue de la Liberté, 1er étage', 'Tunis', 'Tunis', 36.80080000, 10.16570000, 'Lun-Ven: 9h-17h', 'Centre d\'Écoute et d\'Orientation des Femmes Victimes de Violences (CEOFVV). Écoute, soutien psychologique, orientation juridique et sociale, accompagnement. L\'ATFD milite pour l\'égalité entre les sexes et la défense des droits des femmes depuis 1989.', 'https://atfd-tunisie.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(103, 'ATFD - Centre d\'écoute Sfax', 'ECOUTE', '74 229 266', 'section.sfax@atfd-tunisie.org', 'Sfax Centre', 'Sfax', 'Sfax', 34.74060000, 10.76030000, 'Lun-Ven: 9h-16h', 'Centre d\'écoute et d\'orientation pour les femmes victimes de violences. Accompagnement psychologique, juridique et social.', 'https://atfd-tunisie.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(104, 'ATFD - Centre d\'écoute Sousse', 'ECOUTE', '73 202 227', 'section.sousse@atfd-tunisie.org', '4 Rue Doc Kalimat, 4ème étage D2', 'Sousse', 'Sousse', 35.82540000, 10.63600000, 'Lun-Ven: 9h-16h', 'Centre d\'écoute et d\'orientation pour les femmes victimes de violences. Accompagnement psychologique, juridique et social.', 'https://atfd-tunisie.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(105, 'ATFD - Centre d\'écoute Kairouan', 'ECOUTE', '29 809 405', 'section.kairouan@atfd-tunisie.org', 'Rue 20 Mars', 'Kairouan', 'Kairouan', 35.67810000, 10.09630000, 'Lun-Ven: 9h-16h', 'Centre d\'écoute et d\'orientation pour les femmes victimes de violences. Accompagnement psychologique, juridique et social.', 'https://atfd-tunisie.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(106, 'Association Beity - Espace Sidi Ali Azouz', 'HEBERGEMENT', '71 781 397', 'beity.tunisie@gmail.com', 'Médina de Tunis', 'Tunis', 'Tunis', 36.79860000, 10.16990000, '24h/24', 'Centre d\'hébergement d\'urgence pour femmes en situation de vulnérabilité économique et sociale. Capacité de 30 lits. Services : hébergement d\'urgence, suivi santé physique et psychologique, accompagnement social et juridique, scolarisation des enfants.', 'https://beity-tunisie.org', 1, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(107, 'Association Beity - Siège', 'ASSOCIATION', '71 781 397', 'beity.tunisie@gmail.com', 'Tunis', 'Tunis', 'Tunis', 36.80650000, 10.18150000, 'Lun-Ven: 9h-17h', 'Association de lutte contre les discriminations, les violences de genre et la vulnérabilité économique et sociale des femmes. Accueil, écoute, accompagnement social et administratif, conseil juridique, aide judiciaire.', 'https://beity-tunisie.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(108, 'AFTURD - Espace Tanassof', 'JURIDIQUE', '71 780 580', 'l.b.samia@hotmail.com', 'Cité les Roses, Immeuble Sprols, Rue 7301, Bloc 9, Appt 1, El Menzah 9B', 'Tunis', 'Tunis', 36.83910000, 10.18560000, 'Lun-Ven: 8h30-16h30', 'Espace d\'accueil et d\'autonomisation des femmes victimes de violence. Accompagnement juridique, formation, sensibilisation. L\'AFTURD défend les droits des femmes et promeut la culture de l\'égalité depuis 1989.', 'http://www.afturd-tunisie.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(109, 'Centre El-Amen - Hébergement AFTURD', 'HEBERGEMENT', '71 780 580', NULL, 'Tunis', 'Tunis', 'Tunis', 36.82000000, 10.17000000, '24h/24', 'Centre d\'hébergement des femmes victimes de violence, géré par l\'AFTURD en partenariat avec le Ministère de la Femme. Prise en charge conforme à la loi 58-2017 relative à l\'élimination de la violence à l\'égard des femmes.', 'http://www.afturd-tunisie.org', 1, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(110, 'Aswat Nissa', 'ASSOCIATION', '55 809 834', 'contact@aswatnissa.org', '3 Rue Bassora, Lafayette', 'Tunis', 'Tunis', 36.81120000, 10.16950000, 'Lun-Ven: 9h-17h', 'Organisation féministe tunisienne créée en 2011. Lutte contre les discriminations basées sur le genre, promotion de l\'égalité, encouragement de la participation des femmes à la vie publique et politique.', 'https://www.aswatnissa.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(111, 'Centre Nejia - Aswat Nissa', 'ECOUTE', '54 542 500', 'contact@aswatnissa.org', '3 Rue Bassora, Lafayette', 'Tunis', 'Tunis', 36.81120000, 10.16950000, 'Lun-Ven: 9h-16h', 'Premier centre d\'écoute et d\'orientation de la société civile dédié aux femmes victimes de violence sexuelle. Accompagnement juridique, psychologique et social. Service d\'orientation par téléphone.', 'https://www.aswatnissa.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(112, 'CREDIF', 'ASSOCIATION', '71 885 322', 'directeur.general@credif.rnrt.tn', 'Avenue du Roi Abdulaziz Al-Saoud, Rue Farhat Ben Afia, El Manar II', 'Tunis', 'Tunis', 36.83240000, 10.17000000, 'Lun-Ven: 8h-16h', 'Centre de Recherches, d\'Études, de Documentation et d\'Information sur la Femme. Institution publique sous tutelle du Ministère de la Femme. Études, recherches, documentation sur la condition des femmes en Tunisie.', 'http://www.credif.org.tn', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(113, 'Association TAMSS', 'ECOUTE', '71 885 344', 'darine.elouar@gmail.com', 'Tunis', 'Tunis', 'Tunis', 36.80650000, 10.18150000, 'Lun-Ven: 9h-17h', 'Centre de prise en charge des femmes victimes de violences. Écoute, orientation et accompagnement psychosocial et juridique.', NULL, 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(114, 'UNFT - Espace 13 Août', 'ASSOCIATION', '71 256 459', NULL, '56 Boulevard Bab Benat', 'Tunis', 'Tunis', 36.79920000, 10.17100000, 'Lun-Ven: 8h30-16h30', 'Centre d\'assistance et d\'orientation de l\'Union Nationale de la Femme Tunisienne. Accompagnement des femmes victimes de violences, aide sociale et juridique.', 'http://www.unft.org.tn', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(115, 'Hôpital Charles Nicolle - Unité Médico-Judiciaire', 'MEDICAL', '71 578 000', NULL, 'Boulevard 9 Avril 1938', 'Tunis', 'Tunis', 36.79820000, 10.18020000, '24h/24', 'Unité spécialisée dans la prise en charge médico-légale des victimes de violences. Examens médicaux, certificats médico-légaux, orientation vers les services appropriés.', NULL, 1, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(116, 'Hôpital Habib Thameur - Service Gynécologie', 'MEDICAL', '71 397 000', NULL, '8 Rue Ali Ben Ayed, Montfleury', 'Tunis', 'Tunis', 36.78860000, 10.15580000, 'Lun-Sam: 8h-17h', 'Service de gynécologie avec prise en charge des femmes victimes de violences. Consultations, soins et orientation.', NULL, 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(117, 'ONFP - Centre d\'Assistance Psychologique Tunis', 'PSY', '71 571 737', NULL, 'Tunis', 'Tunis', 'Tunis', 36.80650000, 10.18150000, 'Lun-Ven: 8h-16h', 'Centre d\'Assistance Psychologique aux femmes victimes de violence de l\'Office National de la Famille et de la Population. Soutien psychologique, écoute et orientation.', 'http://www.onfp.nat.tn', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(118, 'Tribunal de Première Instance de Tunis', 'JURIDIQUE', '71 340 851', NULL, 'Place du Tribunal, Avenue de Paris', 'Tunis', 'Tunis', 36.79950000, 10.18000000, 'Lun-Ven: 8h-14h', 'Service d\'accueil des victimes. Dépôt de plaintes, demandes de protection, procédures d\'urgence selon la loi 58-2017.', NULL, 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(119, 'Association Femme et Citoyenneté - Le Kef', 'ASSOCIATION', NULL, NULL, 'Le Kef', 'Le Kef', 'Le Kef', 36.18260000, 8.71480000, 'Lun-Ven: 9h-16h', 'Association œuvrant pour les droits des femmes dans le Nord-Ouest tunisien. Accompagnement des femmes victimes de violences, formation, sensibilisation.', NULL, 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(120, 'ATFD - Délégation Bizerte', 'ECOUTE', NULL, NULL, 'Bizerte', 'Bizerte', 'Bizerte', 37.27440000, 9.87390000, 'Mer-Ven: 9h-15h', 'Délégation régionale de l\'ATFD. Écoute et orientation des femmes victimes de violences.', 'https://atfd-tunisie.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(121, 'ATFD - Délégation Gabès', 'ECOUTE', NULL, NULL, 'Gabès', 'Gabès', 'Gabès', 33.88150000, 10.09820000, 'Lun-Jeu: 9h-15h', 'Délégation régionale de l\'ATFD. Écoute et orientation des femmes victimes de violences.', 'https://atfd-tunisie.org', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(122, 'Centre d\'Intégration de Médenine', 'ASSOCIATION', NULL, NULL, 'Médenine', 'Médenine', 'Médenine', 33.33990000, 10.49120000, 'Lun-Ven: 8h30-16h', 'Centre d\'accompagnement et d\'intégration sociale pour les femmes en difficulté.', NULL, 0, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(123, 'Brigade des Femmes et Enfants - Tunis', 'JURIDIQUE', '71 341 411', NULL, 'District de Police, Centre Ville', 'Tunis', 'Tunis', 36.80080000, 10.18000000, '24h/24', 'Unité spécialisée de la police pour enquêter sur les infractions de violence à l\'égard des femmes et des enfants. Dépôt de plaintes, protection d\'urgence.', NULL, 1, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(124, 'Garde Nationale - Unité Violence Femmes', 'JURIDIQUE', '71 860 135', NULL, 'Caserne de la Garde Nationale', 'Tunis', 'Tunis', 36.81000000, 10.17500000, '24h/24', 'Unité spécialisée de la Garde Nationale pour les infractions de violence à l\'égard des femmes. Service disponible dans les zones rurales et périurbaines.', NULL, 1, 'PUBLIE', '2026-01-10 13:09:25', NULL),
(125, 'Ministère de la Femme, Famille et Seniors', 'ASSOCIATION', '71 258 514', NULL, '2 Rue d\'Alger', 'Tunis', 'Tunis', 36.79970000, 10.18000000, 'Lun-Ven: 8h30-17h30', 'Institution gouvernementale responsable des politiques de protection des femmes. Information sur les droits, orientation vers les services compétents.', 'http://www.femmes.gov.tn', 0, 'PUBLIE', '2026-01-10 13:09:25', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `ressources_consultations`
--

CREATE TABLE `ressources_consultations` (
  `consultation_id` bigint(20) NOT NULL,
  `ressource_id` int(11) NOT NULL,
  `session_visiteur_id` varchar(255) DEFAULT NULL,
  `action` enum('VUE','CLIC_TELEPHONE','CLIC_EMAIL','CLIC_SITE') NOT NULL DEFAULT 'VUE',
  `date_consultation` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Statistiques consultations ressources';

--
-- Déchargement des données de la table `ressources_consultations`
--

INSERT INTO `ressources_consultations` (`consultation_id`, `ressource_id`, `session_visiteur_id`, `action`, `date_consultation`) VALUES
(1, 119, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:09:52'),
(2, 119, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:09:54'),
(3, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:14:07'),
(4, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:14:08'),
(5, 106, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:14:08'),
(6, 115, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:14:10'),
(7, 115, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:14:10'),
(8, 112, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:14:11'),
(9, 106, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:14:13'),
(10, 116, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:19:35'),
(11, 106, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:19:36'),
(12, 124, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:19:37'),
(13, 109, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:19:37'),
(14, 116, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:21:16'),
(15, 112, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:21:17'),
(16, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:21:18'),
(17, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:21:18'),
(18, 114, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:21:55'),
(19, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:27:59'),
(20, 117, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:35:18'),
(21, 117, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:35:30'),
(22, 117, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:35:30'),
(23, 117, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:35:31'),
(24, 119, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:37:04'),
(25, 119, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:37:05'),
(26, 117, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:54:51'),
(27, 117, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 13:54:52'),
(28, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:37:08'),
(29, 123, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:37:14'),
(30, 123, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:37:15'),
(31, 124, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:37:18'),
(32, 118, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:37:20'),
(33, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:37:27'),
(34, 103, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:38:48'),
(35, 105, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:38:53'),
(36, 110, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:38:59'),
(37, 110, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:39:00'),
(38, 110, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:39:00'),
(39, 110, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:39:01'),
(40, 117, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:39:59'),
(41, 117, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:40:09'),
(42, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:41:58'),
(43, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:47:40'),
(44, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:47:56'),
(45, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:48:17'),
(46, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:48:39'),
(47, 101, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:49:00'),
(48, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:52:18'),
(49, 119, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:52:53'),
(50, 119, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:52:54'),
(51, 119, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:52:54'),
(52, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:53:02'),
(53, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:53:03'),
(54, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:58:59'),
(55, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 14:59:00'),
(56, 101, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:00:16'),
(57, 101, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:00:16'),
(58, 110, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:02:27'),
(59, 110, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:02:28'),
(60, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:02:50'),
(61, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:05:11'),
(62, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:05:11'),
(63, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:05:31'),
(64, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:06:14'),
(65, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:06:20'),
(66, 106, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:07:00'),
(67, 106, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:07:01'),
(68, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:08:18'),
(69, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:08:37'),
(70, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:08:57'),
(71, 101, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:11:55'),
(72, 119, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:12:00'),
(73, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 15:28:23'),
(74, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 16:42:43'),
(75, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 16:49:13'),
(76, 108, '639f1b023ee30ca38cc2be562e246080', '', '2026-01-10 16:51:09');

-- --------------------------------------------------------

--
-- Structure de la table `sessions_admin`
--

CREATE TABLE `sessions_admin` (
  `session_id` int(11) NOT NULL,
  `admin_id` varchar(36) NOT NULL,
  `token` varchar(255) NOT NULL,
  `date_creation` datetime NOT NULL DEFAULT current_timestamp(),
  `date_expiration` datetime NOT NULL,
  `est_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sessions_admin`
--

INSERT INTO `sessions_admin` (`session_id`, `admin_id`, `token`, `date_creation`, `date_expiration`, `est_active`) VALUES
(1, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'f364d731af465e26c045067ca547ae9ad1b591960d6aee85e3f8ae0890d3fb67', '2026-01-02 14:45:17', '2026-01-02 22:45:17', 1),
(2, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'f10d839bee5641054b2a01dde373cb8982ba6b0c7d7cf90d2995d3e818d3a73a', '2026-01-09 21:10:31', '2026-01-10 05:10:31', 1),
(3, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'b10e821a33d77e4ab3e6f48d9b8c9f03761e423fb4b562e40f630351f2acec87', '2026-01-10 12:48:01', '2026-01-10 20:48:01', 1),
(4, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'cc22a99cf10ba10d446761a21732ac0350629df4c814629af9d38ea74c079a77', '2026-01-17 14:10:03', '2026-01-17 22:10:03', 1),
(5, 'e5b12a12-e763-11f0-84c0-d843ae024d24', '4b3c6081550bc92c987029f715194f43104d1f732356c3ab46e8f79fda44f0d3', '2026-01-17 19:42:14', '2026-01-18 03:42:14', 1),
(6, 'e5b12a12-e763-11f0-84c0-d843ae024d24', 'aca478a405f816bb7f521aff89cda8b912edd5a40f1d01e5c2d35f4ce856cab7', '2026-01-18 10:44:47', '2026-01-18 18:44:47', 1);

-- --------------------------------------------------------

--
-- Structure de la table `sessions_visiteurs`
--

CREATE TABLE `sessions_visiteurs` (
  `session_id` varchar(36) NOT NULL COMMENT 'UUID de session',
  `date_debut` datetime NOT NULL DEFAULT current_timestamp(),
  `date_expiration` datetime NOT NULL,
  `langue` enum('FR','AR') NOT NULL DEFAULT 'FR'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Sessions visiteurs anonymes';

-- --------------------------------------------------------

--
-- Structure de la table `temoignages_visiteurs`
--

CREATE TABLE `temoignages_visiteurs` (
  `temoignage_id` int(11) NOT NULL,
  `compte_id` varchar(36) DEFAULT NULL COMMENT 'ID du compte si connecté',
  `session_visiteur_id` varchar(255) DEFAULT NULL COMMENT 'ID session visiteur anonyme',
  `texte` text NOT NULL COMMENT 'Contenu du témoignage',
  `date_soumission` datetime NOT NULL DEFAULT current_timestamp(),
  `statut` enum('EN_ATTENTE','APPROUVE','REFUSE','PUBLIE') NOT NULL DEFAULT 'EN_ATTENTE',
  `date_moderation` datetime DEFAULT NULL,
  `admin_id` varchar(36) DEFAULT NULL COMMENT 'Admin qui a modéré',
  `notes_moderation` text DEFAULT NULL,
  `est_anonyme` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Témoignages de victimes';

--
-- Déchargement des données de la table `temoignages_visiteurs`
--

INSERT INTO `temoignages_visiteurs` (`temoignage_id`, `compte_id`, `session_visiteur_id`, `texte`, `date_soumission`, `statut`, `date_moderation`, `admin_id`, `notes_moderation`, `est_anonyme`) VALUES
(2, NULL, 'seed-session-001', '[METADATA Age: 27 | Types: psychologique] \r\n     J’ai mis longtemps à réaliser que les paroles blessantes étaient de la violence. Lire des histoires similaires m’a aidée à demander de l’aide.', '2026-01-17 20:12:18', 'APPROUVE', '2026-01-18 10:45:03', 'e5b12a12-e763-11f0-84c0-d843ae024d24', '', 1),
(3, NULL, 'seed-session-002', '[METADATA Age: 35 | Types: reconstruction] \r\n     Après mon départ, j’ai suivi un accompagnement psychologique et j’ai pu reprendre confiance. Partager mon histoire me donne de la force.', '2026-01-17 20:12:18', 'APPROUVE', '2026-01-18 10:45:10', 'e5b12a12-e763-11f0-84c0-d843ae024d24', '', 1),
(4, NULL, 'seed-session-003', '[METADATA Types: verbale, economique] \r\n     Il contrôlait tout : mes comptes, mes sorties, jusqu’à mes messages. J’ai trouvé du soutien via une association partenaire d’AQWA.', '2026-01-17 20:12:18', 'APPROUVE', '2026-01-18 10:45:15', 'e5b12a12-e763-11f0-84c0-d843ae024d24', '', 1);

-- --------------------------------------------------------

--
-- Structure de la table `vault_elements`
--

CREATE TABLE `vault_elements` (
  `element_id` int(11) NOT NULL,
  `compte_id` varchar(36) NOT NULL,
  `type_element` enum('NOTE','PHOTO','DOCUMENT','AUDIO','VIDEO','CONTACT') NOT NULL,
  `titre` varchar(255) DEFAULT NULL,
  `date_incident` datetime DEFAULT NULL,
  `types_violence` longtext DEFAULT NULL COMMENT 'Types de violence (JSON)',
  `contenu_chiffre` text DEFAULT NULL,
  `fichier_nom_original` varchar(255) DEFAULT NULL,
  `fichier_uuid` varchar(100) DEFAULT NULL,
  `fichier_extension` varchar(10) DEFAULT NULL,
  `fichier_taille` int(11) DEFAULT NULL,
  `fichier_chemin` varchar(255) DEFAULT NULL,
  `est_chiffre` tinyint(1) NOT NULL DEFAULT 1,
  `date_creation` datetime NOT NULL DEFAULT current_timestamp(),
  `date_modification` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Éléments stockés dans les vaults';

-- --------------------------------------------------------

--
-- Structure de la table `violentometre_questions`
--

CREATE TABLE `violentometre_questions` (
  `question_id` int(11) NOT NULL,
  `question_texte` text NOT NULL,
  `description` text DEFAULT NULL COMMENT 'Description ou contexte de la question',
  `type_violence` enum('VERT','JAUNE','ORANGE','ROUGE') NOT NULL COMMENT 'Niveau de gravité',
  `ordre` int(11) NOT NULL DEFAULT 0,
  `poids` int(11) NOT NULL DEFAULT 1 COMMENT 'Points attribués si OUI',
  `reponses_json` longtext DEFAULT NULL COMMENT 'Options de réponses JSON',
  `est_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Questions du Violentomètre';

--
-- Déchargement des données de la table `violentometre_questions`
--

INSERT INTO `violentometre_questions` (`question_id`, `question_texte`, `description`, `type_violence`, `ordre`, `poids`, `reponses_json`, `est_active`) VALUES
(1, 'Ton partenaire respecte tes opinions et tes décisions.', 'Évalue le respect mutuel dans la relation', 'VERT', 1, 1, NULL, 1),
(2, 'Tu te sens libre de voir ta famille et tes amis.', 'Évalue la liberté sociale', 'VERT', 2, 1, NULL, 1),
(3, 'Les désaccords peuvent être discutés calmement.', 'Évalue la communication', 'VERT', 3, 1, NULL, 1),
(4, 'Tu te sens soutenue et valorisée dans la relation.', 'Évalue le soutien émotionnel', 'VERT', 4, 1, NULL, 1),
(5, 'Ton partenaire critique souvent ce que tu fais ou dis.', 'Critique excessive', 'JAUNE', 5, 2, NULL, 1),
(6, 'Il se moque parfois de toi ou te rabaisse.', 'Moqueries et rabaissement', 'JAUNE', 6, 2, NULL, 1),
(7, 'Tu adaptes ton comportement pour éviter des conflits.', 'Évitement de conflits', 'JAUNE', 7, 2, NULL, 1),
(8, 'Il te fait culpabiliser ou minimise ce que tu ressens.', 'Culpabilisation', 'JAUNE', 8, 2, NULL, 1),
(9, 'Tu te sens parfois mal à l\'aise ou inquiete dans la relation.', 'Malaise général', 'JAUNE', 9, 2, NULL, 1),
(10, 'Ton partenaire cherche à contrôler tes sorties ou fréquentations.', 'Contrôle social', 'ORANGE', 10, 3, NULL, 1),
(11, 'Il surveille ton téléphone ou tes réseaux sociaux.', 'Surveillance numérique', 'ORANGE', 11, 3, NULL, 1),
(12, 'Il t\'isole progressivement de tes proches.', 'Isolement', 'ORANGE', 12, 3, NULL, 1),
(13, 'Il te fait des reproches constants.', 'Reproches permanents', 'ORANGE', 13, 3, NULL, 1),
(14, 'Il utilise le chantage, la jalousie ou les menaces pour te contrôler.', 'Chantage et menaces', 'ORANGE', 14, 3, NULL, 1),
(15, 'Ton partenaire t\'insulte, t\'humilie ou te dénigre.', 'Insultes et humiliation', 'ROUGE', 15, 4, NULL, 1),
(16, 'Il crie contre toi ou te fait peur par son comportement.', 'Intimidation verbale', 'ROUGE', 16, 4, NULL, 1),
(17, 'Il te menace ou te fait vivre dans la peur.', 'Menaces', 'ROUGE', 17, 4, NULL, 1),
(18, 'Il te fait croire que tout est de ta faute.', 'Manipulation psychologique', 'ROUGE', 18, 4, NULL, 1),
(19, 'Ton partenaire t\'a déjà poussée, frappée ou fait mal physiquement.', 'Violence physique directe', 'ROUGE', 19, 5, NULL, 1),
(20, 'Il t\'empêche de partir ou te retient contre ta volonté.', 'Séquestration', 'ROUGE', 20, 5, NULL, 1),
(21, 'Tu as déjà eu peur pour ta sécurité physique.', 'Peur pour sa sécurité', 'ROUGE', 21, 5, NULL, 1),
(22, 'Ton a partenaire t\'a forcée à une relation ou un geste intime.', 'Violence sexuelle', 'ROUGE', 22, 5, NULL, 1),
(23, 'Il ne respecte pas ton refus ou ton consentement.', 'Non-respect du consentement', 'ROUGE', 23, 5, NULL, 1);

-- --------------------------------------------------------

--
-- Structure de la table `violentometre_resultats`
--

CREATE TABLE `violentometre_resultats` (
  `resultat_id` int(11) NOT NULL,
  `compte_id` varchar(36) DEFAULT NULL COMMENT 'Si utilisateur connecté',
  `session_visiteur_id` varchar(255) DEFAULT NULL COMMENT 'Si anonyme',
  `mode` enum('ANONYME','COMPTE') NOT NULL DEFAULT 'ANONYME',
  `score_total` int(11) NOT NULL,
  `niveau` enum('VERT','JAUNE','ORANGE','ROUGE') NOT NULL,
  `reponses_json` longtext NOT NULL COMMENT 'Réponses au format JSON',
  `date_evaluation` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Résultats des tests Violentomètre';

--
-- Déchargement des données de la table `violentometre_resultats`
--

INSERT INTO `violentometre_resultats` (`resultat_id`, `compte_id`, `session_visiteur_id`, `mode`, `score_total`, `niveau`, `reponses_json`, `date_evaluation`) VALUES
(1, NULL, '639f1b023ee30ca38cc2be562e246080', '', 2, 'VERT', '[\"souvent\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\"]', '2026-01-10 12:08:44'),
(2, NULL, '639f1b023ee30ca38cc2be562e246080', '', 0, 'VERT', '[\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\"]', '2026-01-10 12:15:22'),
(3, NULL, '639f1b023ee30ca38cc2be562e246080', '', 0, 'VERT', '[\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\"]', '2026-01-10 12:20:40'),
(4, NULL, '639f1b023ee30ca38cc2be562e246080', '', 140, 'ROUGE', '[\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\"]', '2026-01-10 18:47:41'),
(5, NULL, '166ab9f565b3f9df18c897585563046a', '', 140, 'ROUGE', '[\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\"]', '2026-01-16 15:07:15'),
(6, NULL, '166ab9f565b3f9df18c897585563046a', '', 140, 'ROUGE', '[\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\"]', '2026-01-16 17:07:38'),
(7, NULL, 'cd4be9ac73f2023cf414162018378d47', '', 132, 'ROUGE', '[\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"jamais\",\"souvent\",\"souvent\",\"souvent\",\"souvent\",\"souvent\"]', '2026-01-17 18:46:39'),
(8, NULL, 'cd4be9ac73f2023cf414162018378d47', '', 0, 'VERT', '[\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\",\"jamais\"]', '2026-01-17 18:57:45');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `admin_logs`
--
ALTER TABLE `admin_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `idx_admin` (`admin_id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_entite` (`entite`),
  ADD KEY `idx_date` (`date_action`);

--
-- Index pour la table `comptes_admin`
--
ALTER TABLE `comptes_admin`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`),
  ADD KEY `idx_actif` (`est_actif`);

--
-- Index pour la table `comptes_vault`
--
ALTER TABLE `comptes_vault`
  ADD PRIMARY KEY (`compte_id`),
  ADD UNIQUE KEY `identifiant` (`identifiant`),
  ADD KEY `idx_identifiant` (`identifiant`),
  ADD KEY `idx_verrouille` (`est_verrouille`);

--
-- Index pour la table `contenus`
--
ALTER TABLE `contenus`
  ADD PRIMARY KEY (`contenu_id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `idx_type` (`type`),
  ADD KEY `idx_categorie` (`categorie`),
  ADD KEY `idx_slug` (`slug`),
  ADD KEY `idx_statut` (`statut`);

--
-- Index pour la table `messages_contact`
--
ALTER TABLE `messages_contact`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `idx_date` (`date_envoi`),
  ADD KEY `idx_lu` (`est_lu`),
  ADD KEY `idx_repondu` (`est_repondu`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Index pour la table `ressources`
--
ALTER TABLE `ressources`
  ADD PRIMARY KEY (`ressource_id`),
  ADD KEY `idx_type` (`type`),
  ADD KEY `idx_ville` (`ville`),
  ADD KEY `idx_statut` (`statut`);

--
-- Index pour la table `ressources_consultations`
--
ALTER TABLE `ressources_consultations`
  ADD PRIMARY KEY (`consultation_id`),
  ADD KEY `idx_ressource` (`ressource_id`),
  ADD KEY `idx_date` (`date_consultation`);

--
-- Index pour la table `sessions_admin`
--
ALTER TABLE `sessions_admin`
  ADD PRIMARY KEY (`session_id`),
  ADD UNIQUE KEY `token` (`token`),
  ADD KEY `idx_token` (`token`),
  ADD KEY `idx_admin_id` (`admin_id`),
  ADD KEY `idx_active` (`est_active`);

--
-- Index pour la table `sessions_visiteurs`
--
ALTER TABLE `sessions_visiteurs`
  ADD PRIMARY KEY (`session_id`),
  ADD KEY `idx_expiration` (`date_expiration`);

--
-- Index pour la table `temoignages_visiteurs`
--
ALTER TABLE `temoignages_visiteurs`
  ADD PRIMARY KEY (`temoignage_id`),
  ADD KEY `idx_statut` (`statut`),
  ADD KEY `idx_date` (`date_soumission`),
  ADD KEY `admin_id` (`admin_id`);

--
-- Index pour la table `vault_elements`
--
ALTER TABLE `vault_elements`
  ADD PRIMARY KEY (`element_id`),
  ADD KEY `idx_compte` (`compte_id`),
  ADD KEY `idx_type` (`type_element`),
  ADD KEY `idx_date_creation` (`date_creation`);

--
-- Index pour la table `violentometre_questions`
--
ALTER TABLE `violentometre_questions`
  ADD PRIMARY KEY (`question_id`),
  ADD KEY `idx_ordre` (`ordre`),
  ADD KEY `idx_type` (`type_violence`),
  ADD KEY `idx_active` (`est_active`);

--
-- Index pour la table `violentometre_resultats`
--
ALTER TABLE `violentometre_resultats`
  ADD PRIMARY KEY (`resultat_id`),
  ADD KEY `idx_niveau` (`niveau`),
  ADD KEY `idx_date` (`date_evaluation`),
  ADD KEY `idx_compte` (`compte_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `admin_logs`
--
ALTER TABLE `admin_logs`
  MODIFY `log_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT pour la table `contenus`
--
ALTER TABLE `contenus`
  MODIFY `contenu_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `messages_contact`
--
ALTER TABLE `messages_contact`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `ressources`
--
ALTER TABLE `ressources`
  MODIFY `ressource_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=126;

--
-- AUTO_INCREMENT pour la table `ressources_consultations`
--
ALTER TABLE `ressources_consultations`
  MODIFY `consultation_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT pour la table `sessions_admin`
--
ALTER TABLE `sessions_admin`
  MODIFY `session_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `temoignages_visiteurs`
--
ALTER TABLE `temoignages_visiteurs`
  MODIFY `temoignage_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `vault_elements`
--
ALTER TABLE `vault_elements`
  MODIFY `element_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `violentometre_questions`
--
ALTER TABLE `violentometre_questions`
  MODIFY `question_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT pour la table `violentometre_resultats`
--
ALTER TABLE `violentometre_resultats`
  MODIFY `resultat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `admin_logs`
--
ALTER TABLE `admin_logs`
  ADD CONSTRAINT `admin_logs_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `comptes_admin` (`admin_id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `messages_contact`
--
ALTER TABLE `messages_contact`
  ADD CONSTRAINT `messages_contact_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `comptes_admin` (`admin_id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `ressources_consultations`
--
ALTER TABLE `ressources_consultations`
  ADD CONSTRAINT `ressources_consultations_ibfk_1` FOREIGN KEY (`ressource_id`) REFERENCES `ressources` (`ressource_id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `sessions_admin`
--
ALTER TABLE `sessions_admin`
  ADD CONSTRAINT `sessions_admin_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `comptes_admin` (`admin_id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `temoignages_visiteurs`
--
ALTER TABLE `temoignages_visiteurs`
  ADD CONSTRAINT `temoignages_visiteurs_ibfk_1` FOREIGN KEY (`admin_id`) REFERENCES `comptes_admin` (`admin_id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `vault_elements`
--
ALTER TABLE `vault_elements`
  ADD CONSTRAINT `vault_elements_ibfk_1` FOREIGN KEY (`compte_id`) REFERENCES `comptes_vault` (`compte_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
