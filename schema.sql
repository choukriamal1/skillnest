DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest CHARACTER SET utf8mb4;
USE skillnest;

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE, 
    description_categorie TEXT,
    created_at DATE NOT NULL DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(100) NOT NULL UNIQUE,
    description_cour TEXT NOT NULL,
    formateur VARCHAR(20) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    language_cour ENUM('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duree_en_heures DECIMAL(5,2) NOT NULL DEFAULT(CURRENT_TIMESTAMP) CHECK(duree_en_heures>0),
    prix DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(prix>=0),
    note DECIMAL(4,2) DEFAULT 0 CHECK(note>=0 AND note<=5),
    nbr_inscrit INT NOT NULL DEFAULT 0 CHECK (nbr_inscrit>=0),
    etat ENUM('publie', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_pub DATE,
    categories_id INT NOT NULL,
    FOREIGN KEY (categories_id) REFERENCES categories(id) ON DELETE RESTRICT ON UPDATE CASCADE
);

    SHOW TABLES;
    DESCRIBE courses;
    INSERT INTO categories (nom, description_categorie) VALUES (amal1, descreption1);
    constraint check_nbr CHECK (nbr < =15)