/* =====================================================
   Création de la base de données TIFOSI
   SGBD : MySQL
   Description : Schéma conforme au MCD fourni
   ===================================================== */

-- Suppression de la base si elle existe (optionnel)
DROP DATABASE IF EXISTS tifosi;

-- Création de la base de données
CREATE DATABASE tifosi
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE tifosi;

-- =====================================================
-- TABLE : ingredient
-- =====================================================
CREATE TABLE ingredient (
    id_ingredient INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE
);

-- =====================================================
-- TABLE : focaccia
-- =====================================================
CREATE TABLE focaccia (
    id_focaccia INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE,
    prix DECIMAL(5,2) NOT NULL CHECK (prix > 0)
);

-- =====================================================
-- TABLE : client
-- =====================================================
CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    code_postal INT NOT NULL
);

-- =====================================================
-- TABLE : marque
-- =====================================================
CREATE TABLE marque (
    id_marque INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL UNIQUE
);

-- =====================================================
-- TABLE : boisson
-- Relation : appartient (boisson → marque)
-- =====================================================
CREATE TABLE boisson (
    id_boisson INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    id_marque INT NOT NULL,
    CONSTRAINT fk_boisson_marque
        FOREIGN KEY (id_marque)
        REFERENCES marque(id_marque)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLE : menu
-- Relation : est constituée (menu → focaccia)
-- =====================================================
CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prix DECIMAL(5,2) NOT NULL CHECK (prix > 0),
    id_focaccia INT NOT NULL,
    CONSTRAINT fk_menu_focaccia
        FOREIGN KEY (id_focaccia)
        REFERENCES focaccia(id_focaccia)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- =====================================================
-- TABLE : focaccia_ingredient
-- Relation : comprend (quantité)
-- =====================================================
CREATE TABLE focaccia_ingredient (
    id_focaccia INT NOT NULL,
    id_ingredient INT NOT NULL,
    quantite INT NOT NULL CHECK (quantite > 0),
    PRIMARY KEY (id_focaccia, id_ingredient),
    CONSTRAINT fk_fi_focaccia
        FOREIGN KEY (id_focaccia)
        REFERENCES focaccia(id_focaccia)
        ON DELETE CASCADE,
    CONSTRAINT fk_fi_ingredient
        FOREIGN KEY (id_ingredient)
        REFERENCES ingredient(id_ingredient)
        ON DELETE RESTRICT
);

-- =====================================================
-- TABLE : menu_boisson
-- Relation : contient
-- =====================================================
CREATE TABLE menu_boisson (
    id_menu INT NOT NULL,
    id_boisson INT NOT NULL,
    PRIMARY KEY (id_menu, id_boisson),
    CONSTRAINT fk_mb_menu
        FOREIGN KEY (id_menu)
        REFERENCES menu(id_menu)
        ON DELETE CASCADE,
    CONSTRAINT fk_mb_boisson
        FOREIGN KEY (id_boisson)
        REFERENCES boisson(id_boisson)
        ON DELETE RESTRICT
);

-- =====================================================
-- TABLE : achat
-- Relation : achète (date_achat)
-- =====================================================
CREATE TABLE achat (
    id_client INT NOT NULL,
    id_menu INT NOT NULL,
    date_achat DATE NOT NULL,
    PRIMARY KEY (id_client, id_menu, date_achat),
    CONSTRAINT fk_achat_client
        FOREIGN KEY (id_client)
        REFERENCES client(id_client)
        ON DELETE CASCADE,
    CONSTRAINT fk_achat_menu
        FOREIGN KEY (id_menu)
        REFERENCES menu(id_menu)
        ON DELETE RESTRICT
);
