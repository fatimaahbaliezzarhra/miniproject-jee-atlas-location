
CREATE DATABASE IF NOT EXISTS location_voitures CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE location_voitures;

DROP TABLE IF EXISTS location;
DROP TABLE IF EXISTS voiture;
DROP TABLE IF EXISTS categorie;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS utilisateur;


CREATE TABLE utilisateur (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL
);

CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    id_utilisateur INT UNIQUE NOT NULL,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur)
);

CREATE TABLE categorie (
    id_categorie INT AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL,
    prix_base_jour DECIMAL(10,2) NOT NULL
);

CREATE TABLE voiture (
    id_voiture INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    marque VARCHAR(50) NOT NULL,
    modele VARCHAR(50) NOT NULL,
    statut VARCHAR(20) DEFAULT 'DISPONIBLE',
    id_categorie INT NOT NULL,
    FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie)
);

CREATE TABLE location (
    id_location INT AUTO_INCREMENT PRIMARY KEY,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    montant_total DECIMAL(10,2) NOT NULL,
    statut VARCHAR(20) DEFAULT 'RESERVE',
    id_client INT NOT NULL,
    id_voiture INT NOT NULL,
    FOREIGN KEY (id_client) REFERENCES client(id_client),
    FOREIGN KEY (id_voiture) REFERENCES voiture(id_voiture)
);

-- Reset the auto-increment IDs so they start from 1 again
ALTER TABLE categorie AUTO_INCREMENT = 1;
ALTER TABLE voiture AUTO_INCREMENT = 1;

-- 2. Add the simplified Categories
-- ID 1: Economique
INSERT INTO categorie (libelle, prix_base_jour) VALUES ('Economique', 200.00);
-- ID 2: Premium
INSERT INTO categorie (libelle, prix_base_jour) VALUES ('Premium', 700.00);
-- ID 3: Luxe
INSERT INTO categorie (libelle, prix_base_jour) VALUES ('Luxe', 1000.00);

-- 3. Add the Cars (Linked to their category ID)

-- --- CATEGORY 1: ECONOMIQUE (200 - 250 DH) ---
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES ('11111-A-1', 'Renault', 'Mégane', 'DISPONIBLE', 1);
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES ('22222-B-2', 'Renault', 'Clio 4', 'DISPONIBLE', 1);
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES ('33333-C-3', 'Dacia', 'Sandero', 'DISPONIBLE', 1);
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES ('44444-D-4', 'Dacia', 'Duster', 'DISPONIBLE', 1);
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES ('55555-E-5', 'Hyundai', 'Tucson', 'DISPONIBLE', 1);
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES ('66666-F-6', 'BYD', 'Atto 3', 'DISPONIBLE', 1);

-- --- CATEGORY 2: PREMIUM (700 DH) ---
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES ('77777-G-7', 'Land Rover', 'Range Rover', 'DISPONIBLE', 2);

-- --- CATEGORY 3: LUXE (1000 - 2000 DH) ---
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES ('88888-H-8', 'BMW', 'Série 7 G90', 'DISPONIBLE', 3);
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES ('99999-I-9', 'Mercedes', 'Maybach', 'DISPONIBLE', 3);

-- 1. Add a SUPERVISOR (Password: admin123)
INSERT INTO utilisateur (email, mot_de_passe, role) 
VALUES ('admin@estkhenifra.ma', 'admin123', 'SUPERVISOR');

-- 2. Add a CLIENT (Password: client123)
INSERT INTO utilisateur (email, mot_de_passe, role) 
VALUES ('fatima@gmail.com', 'client123', 'CLIENT');

-- 3. Link the Client to the Client table (assuming the user ID is 2)
INSERT INTO client (nom, prenom, telephone, id_utilisateur) 
VALUES ('Ezzahra', 'Fatima', '0600000000', 2);

-- 6. Add a Location (Client 1 renting Car 1)
INSERT INTO location (date_debut, date_fin, montant_total, statut, id_client, id_voiture) 
VALUES ('2026-12-10', '2026-12-15', 2250.00, 'RESERVE', 1, 1);