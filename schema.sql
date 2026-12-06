
CREATE DATABASE IF NOT EXISTS location_voitures CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE location_voitures;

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
-- 1. Add a SUPERVISOR (Password: admin123)
INSERT INTO utilisateur (email, mot_de_passe, role) 
VALUES ('admin@estkhenifra.ma', 'admin123', 'SUPERVISOR');

-- 2. Add a CLIENT (Password: client123)
INSERT INTO utilisateur (email, mot_de_passe, role) 
VALUES ('fatima@gmail.com', 'client123', 'CLIENT');

-- 3. Link the Client to the Client table (assuming the user ID is 2)
INSERT INTO client (nom, prenom, telephone, id_utilisateur) 
VALUES ('Ezzahra', 'Fatima', '0600000000', 2);

-- 4. Add Categories
INSERT INTO categorie (libelle, prix_base_jour) VALUES ('SUV', 450.00);
INSERT INTO categorie (libelle, prix_base_jour) VALUES ('Citadine', 250.00);

-- 5. Add Cars (linked to categories 1 and 2)
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) 
VALUES ('12345-A-6', 'Dacia', 'Duster', 'DISPONIBLE', 1);
INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) 
VALUES ('67890-B-6', 'Renault', 'Clio', 'DISPONIBLE', 2);

-- 6. Add a Location (Client 1 renting Car 1)
INSERT INTO location (date_debut, date_fin, montant_total, statut, id_client, id_voiture) 
VALUES ('2026-12-10', '2026-12-15', 2250.00, 'RESERVE', 1, 1);