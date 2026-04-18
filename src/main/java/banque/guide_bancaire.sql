drop database if exists guide_bancaire;


-- ==========================================
-- 1. Création de la base de données
-- ==========================================
CREATE DATABASE guide_bancaire;
USE guide_bancaire;

-- ==========================================
-- 2. Table BANQUE
-- ==========================================
CREATE TABLE BANQUE (
    id_banque INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255),
    url VARCHAR(100),
    presentation text,
    services text,
    avantages text ,
    inconvenients text
);

-- ==========================================
-- 3. Table PRODUIT_BANCAIRE
-- ==========================================
CREATE TABLE PRODUIT_BANCAIRE (
    id_produit INT AUTO_INCREMENT PRIMARY KEY,
    id_banque INT NOT NULL,
    nom VARCHAR(100) NOT NULL,
    description TEXT,
    type VARCHAR(50),
    taux DECIMAL(5,2),
    conditions TEXT,
    FOREIGN KEY (id_banque) REFERENCES BANQUE(id_banque)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ==========================================
-- 4. Table UTILISATEUR
-- ==========================================
CREATE TABLE UTILISATEUR (
    id_user INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL
);

-- ==========================================
-- 5. Table FAVORIS
-- ==========================================
CREATE TABLE favori (
    id_favori   INT AUTO_INCREMENT PRIMARY KEY,
    id_user     INT NOT NULL,
    id_banque   INT NOT NULL,
    date_ajout  DATETIME DEFAULT NOW(),
    FOREIGN KEY (id_user)   REFERENCES utilisateur(id_user)  ON DELETE CASCADE,
    FOREIGN KEY (id_banque) REFERENCES banque(id_banque)     ON DELETE CASCADE,
    UNIQUE KEY unique_favori (id_user, id_banque)
);

-- ==========================================
-- 6. Table MESSAGE
-- ==========================================
CREATE TABLE MESSAGE (
    id_message INT AUTO_INCREMENT PRIMARY KEY,
    id_user INT NOT NULL,
    objet VARCHAR(150),
    contenu TEXT NOT NULL,
    date_message DATETIME DEFAULT CURRENT_TIMESTAMP,
    statut VARCHAR(20) DEFAULT 'non lu',
    FOREIGN KEY (id_user) REFERENCES UTILISATEUR(id_user)
        ON DELETE CASCADE ON UPDATE CASCADE
);


