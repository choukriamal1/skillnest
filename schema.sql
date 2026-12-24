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
    duree_en_heures DECIMAL(5,2) NOT NULL CHECK(duree_en_heures>0),
);

ALTER table courses ADD prix DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(prix>=0),
    note DECIMAL(4,2) NULL CHECK(note>=0 AND note<=5),
    nbr_inscrit INT NOT NULL DEFAULT 0 CHECK (nbr_inscrit>=0),
    etat ENUM('publie', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_pub DATE,
    categories_id INT NOT NULL,
    FOREIGN KEY (categories_id) REFERENCES categories(id) ON DELETE RESTRICT ON UPDATE CASCADE 
);

    SHOW TABLES;
    DESCRIBE courses;
    -- Une catégorie peut contenir plusieurs cours. Un cours appartient à une seule catégorie.
    -- Voici le diagram ERD : file:///C:/Users/YouCode/Downloads/Untitled.svg