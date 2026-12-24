SET NAMES utf8mb4;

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
    prix DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK(prix>=0),
    note DECIMAL(4,2) NULL CHECK(note>=0 AND note<=5),
    nbr_inscrit INT NOT NULL DEFAULT 0 CHECK (nbr_inscrit>=0),
    etat ENUM('publie', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_pub DATE,
    categories_id INT NOT NULL,
    FOREIGN KEY (categories_id) REFERENCES categories(id) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom varchar(100) NOT NULL,
    email varchar(100) NOT NULL UNIQUE,
    mot_de_passe varchar(255) NOT NULL,
    roles ENUM('apprenant', 'admin') NOT NULL DEFAULT 'apprenant', 
    date_creat DATE DEFAULT (CURRENT_DATE)
);


CREATE TABLE lessons (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(100) NOT NULL,
    position INT NOT NULL CHECK(position > 0),
    duree_min INT NOT NULL CHECK(duree_min > 0),
    course_id INT NOT NULL,
    UNIQUE(course_id, position),
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE ON UPDATE CASCADE
);
CREATE TABLE enrollments (
  id INT PRIMARY KEY AUTO_INCREMENT,
  date_jour DATE NOT NULL DEFAULT (CURRENT_DATE),
  progression INT NOT NULL DEFAULT 0 CHECK (progression BETWEEN 0 AND 100) ,
  user_id INT NOT NULL ,
  course_id INT NOT NULL,
  UNIQUE(user_id, course_id),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT ON UPDATE CASCADE,
  FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE RESTRICT ON UPDATE CASCADE
);

SHOW TABLES;
DESCRIBE courses;
DESCRIBE users;
DESCRIBE lessons;
DESCRIBE enrollments;
