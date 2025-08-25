CREATE DATABASE IF NOT EXISTS bibliotheque_db;
USE bibliotheque_db;
DROP TABLE IF EXISTS emprunts;
DROP TABLE IF EXISTS livres;
DROP TABLE IF EXISTS utilisateurs;
CREATE TABLE utilisateurs (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);
CREATE TABLE livres (
    id_livre INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    auteur VARCHAR(100),
    categorie VARCHAR(50)
);
CREATE TABLE emprunts (
    id_emprunt INT AUTO_INCREMENT PRIMARY KEY,
    id_utilisateur INT NOT NULL,
    id_livre INT NOT NULL,
    date_emprunt DATE,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateurs(id_utilisateur),
    FOREIGN KEY (id_livre) REFERENCES livres(id_livre)
);
INSERT INTO utilisateurs (nom, email) VALUES
('Saliou Sene', 'saliou@example.com'),
('Amina Ndiaye', 'amina@example.com');
INSERT INTO livres (titre, auteur, categorie) VALUES
('MongoDB Basics', 'John Doe', 'Informatique'),
('Apprendre Python', 'Jane Smith', 'Programmation');
INSERT INTO emprunts (id_utilisateur, id_livre, date_emprunt) VALUES
(1, 2, '2025-08-25'),
(2, 1, '2025-08-24');
SELECT u.nom AS utilisateur, l.titre AS livre, e.date_emprunt
FROM emprunts e
JOIN utilisateurs u ON e.id_utilisateur = u.id_utilisateur
JOIN livres l ON e.id_livre = l.id_livre
WHERE u.nom = 'Saliou Sene';
SELECT * 
FROM livres
WHERE id_livre NOT IN (SELECT id_livre FROM emprunts);
SELECT categorie, COUNT(*) AS total_livres
FROM livres
GROUP BY categorie;
SELECT e.id_emprunt, u.nom AS utilisateur, l.titre AS livre, e.date_emprunt
FROM emprunts e
JOIN utilisateurs u ON e.id_utilisateur = u.id_utilisateur
JOIN livres l ON e.id_livre = l.id_livre;