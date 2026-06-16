-- =====================================================================
-- SCHEMA DE LA BASE DE DONNÉES DU MUSÉE NUMÉRIQUE DE CÔTE D'IVOIRE (MNC)
-- Compatible avec MySQL 5.7+ / 8.0+
-- =====================================================================

CREATE DATABASE IF NOT EXISTS musee_db DEFAULT CHARACTER SET 'utf8mb4' COLLATE 'utf8mb4_unicode_ci';
USE musee_db;

-- 1. Table : users (Utilisateurs & Administrateurs)
CREATE TABLE IF NOT EXISTS users (
    email VARCHAR(191) PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    mot_passe VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL DEFAULT 'visiteur',
    avatar_url VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Table : ethnies (Origines Culturelles)
CREATE TABLE IF NOT EXISTS ethnies (
    id_ethnie INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    region_origine VARCHAR(255) NOT NULL,
    rituel_principal VARCHAR(255) NOT NULL,
    art_caracteristique VARCHAR(255) NOT NULL,
    image_url VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Table : emplacements (Garde / Galeries du musée)
CREATE TABLE IF NOT EXISTS emplacements (
    id_emplacement INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    localisation VARCHAR(255) NULL,
    type_emplacement VARCHAR(100) NULL,
    capacity INT DEFAULT 30,
    temperature VARCHAR(50) DEFAULT '21°C',
    humidite VARCHAR(50) DEFAULT '45%'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Table : oeuvres (Le Catalogue du patrimoine)
CREATE TABLE IF NOT EXISTS oeuvres (
    id_oeuvre INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    description TEXT NOT NULL,
    type_oeuvre VARCHAR(100) NOT NULL,
    taille VARCHAR(50) NOT NULL,
    date_reception DATE NOT NULL,
    id_ethnie INT NOT NULL,
    id_emplacement INT NOT NULL,
    image_principale TEXT NOT NULL,
    image_2d TEXT NOT NULL,
    modele_3d VARCHAR(255) NULL,
    audio_description TEXT NOT NULL,
    audio_duration VARCHAR(20) DEFAULT '2:00',
    region_ivoirienne VARCHAR(150) NOT NULL,
    popularity INT DEFAULT 50,
    annee_creation VARCHAR(100) NULL,
    FOREIGN KEY (id_ethnie) REFERENCES ethnies(id_ethnie) ON DELETE RESTRICT,
    FOREIGN KEY (id_emplacement) REFERENCES emplacements(id_emplacement) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Table : tickets (Sésames d'accès)
CREATE TABLE IF NOT EXISTS tickets (
    id_ticket INT AUTO_INCREMENT PRIMARY KEY,
    nom_visiteur VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL,
    date_visite DATE NOT NULL,
    type_ticket VARCHAR(50) NOT NULL,
    statut VARCHAR(50) NOT NULL DEFAULT 'en_attente',
    date_reservation DATE NOT NULL,
    code_unique VARCHAR(100) NOT NULL UNIQUE,
    prix INT NOT NULL,
    activation_time BIGINT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. Table : commentaires (Le livre d'or)
CREATE TABLE IF NOT EXISTS commentaires (
    id_commentaire INT AUTO_INCREMENT PRIMARY KEY,
    nom_user VARCHAR(100) NOT NULL,
    id_oeuvre INT NOT NULL,
    commentaire TEXT NOT NULL,
    date_commentaire DATETIME NOT NULL,
    FOREIGN KEY (id_oeuvre) REFERENCES oeuvres(id_oeuvre) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 7. Table : actualites (Le carrousel d'actualités)
CREATE TABLE IF NOT EXISTS actualites (
    id_actualite INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(255) NOT NULL,
    contenu TEXT NOT NULL,
    image TEXT NOT NULL,
    date_publication DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
