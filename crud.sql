USE skillnest;

INSERT INTO courses (titre, description_cour, formateur, niveau, language_cour, duree_en_heures, prix, note, nbr_inscrit, etat, date_pub, categories_id) VALUES
('Git et GitHub', 'Apprendre à gérer les versions avec Git et GitHub',  'Ahmed Ali', 'debutant',  'fr',   8,  100,   NULL,   0,  'brouillon',    NULL,  1);

SELECT * FROM courses WHERE id =4;
UPDATE courses SET etat = 'publie', date_pub = CURDATE() WHERE id=4;

SELECT * FROM courses WHERE id=1;
UPDATE courses SET nbr_inscrit=nbr_inscrit+1 WHERE id=1;

SELECT * FROM courses WHERE id=2;
UPDATE courses SET prix = prix - (prix*0.2) WHERE id =2;

SELECT * FROM courses WHERE id=3;
DELETE FROM courses WHERE id =3;

SELECT * FROM categories WHERE id=1;
DELETE FROM categories WHERE id=1;
-- Cannot delete or update a parent row: a foreign key constraint fails (`skillnest`.`courses`, CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`categories_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE)
--  La suppression est refusée car cette catégorie est encore utilisée par des cours
--  on a ON DELETE RESTRICT qui protege la relation entre les tables

SELECT * FROM categories;

INSERT INTO courses(titre, description_cour, formateur, niveau, language_cour, duree_en_heures, prix, note, nbr_inscrit, etat, date_pub, categories_id) VALUES
('Cours test durée', 'Test de la contrainte CHECK', 'Ahmed Ali', 'debutant', 'fr', 0, 100, 0, 0,'brouillon', NULL, 1);
--  Check constraint 'courses_chk_1' is violated.
-- la constrainte CHECK refuse l insertion d une durée null

INSERT INTO categories(nom, description_categorie) VALUES
('Programmation', 'Catégorie dupliquée');
--  Duplicate entry 'Programmation' for key 'categories.nom'
--  unique interdit de repeter le nom 

