CREATE DATABASE budget_db;
USE budget_db;

CREATE TABLE utilisateur (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100),
    email VARCHAR(100)
);
CREATE TABLE Categorie (
    id_categorie INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL
);
CREATE TABLE Revenu (
    id_revenu INT AUTO_INCREMENT PRIMARY KEY,
    montant DECIMAL(10,2),
    date_revenu DATE,
    id_utilisateur INT,
    id_categorie INT,
    FOREIGN KEY (id_utilisateur) REFERENCES Utilisateur(id_utilisateur),
    FOREIGN KEY (id_categorie) REFERENCES Categorie(id_categorie)
);
CREATE TABLE Depense (
    id_depense INT AUTO_INCREMENT PRIMARY KEY,
    montant DECIMAL(10,2),
    date_depense DATE,
    id_utilisateur INT,
    id_categorie INT,
    FOREIGN KEY (id_utilisateur) REFERENCES Utilisateur(id_utilisateur),
    FOREIGN KEY (id_categorie) REFERENCES Categorie(id_categorie)
);
INSERT INTO Utilisateur (nom, email) VALUES
('Saliou Sene', 'saliou@example.com'),
('Amina Ndiaye', 'amina@example.com');
INSERT INTO Categorie (nom) VALUES
('Salaire'),
('Alimentation'),
('Transport'),
('Loisirs');
INSERT INTO Revenu (montant, date_revenu, id_utilisateur, id_categorie) VALUES
(500000, '2025-01-05', 1, 1),
(450000, '2025-01-10', 2, 1);
INSERT INTO Depense (montant, date_depense, id_utilisateur, id_categorie) VALUES
(80000, '2025-01-15', 1, 2),
(30000, '2025-01-20', 1, 3),
(50000, '2025-01-18', 2, 4);
SELECT * FROM Utilisateur;
SELECT u.nom, d.montant, d.date_depense, c.nom AS categorie
FROM Depense d
JOIN Utilisateur u ON d.id_utilisateur = u.id_utilisateur
JOIN Categorie c ON d.id_categorie = c.id_categorie;
SELECT u.nom, SUM(r.montant) AS total_revenus
FROM Revenu r
JOIN Utilisateur u ON r.id_utilisateur = u.id_utilisateur
GROUP BY u.nom;
SELECT u.nom, SUM(d.montant) AS total_depenses
FROM Depense d
JOIN Utilisateur u ON d.id_utilisateur = u.id_utilisateur
GROUP BY u.nom;
SELECT u.nom,
       IFNULL(SUM(r.montant),0) - IFNULL(SUM(d.montant),0) AS solde
FROM Utilisateur u
LEFT JOIN Revenu r ON u.id_utilisateur = r.id_utilisateur
LEFT JOIN Depense d ON u.id_utilisateur = d.id_utilisateur
GROUP BY u.nom;

