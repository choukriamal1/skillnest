USE skillnest;

INSERT INTO categories (nom, description_categorie) VALUES 
('Programmation', 'Apprentissage des langages de programmation'),
('Web Design', 'Création et conception des interfaces web'),
('Base de données', 'Gestion et manipulation des bases de données'),
('Cybersécurité', 'Protection des systèmes et des données'),
('Intelligence artificielle', 'Découverte d intelligence artificielle'),
('Marketing digital', 'Stratégies de marketing sur Internet');

INSERT INTO courses (titre, description_cour, formateur, niveau, language_cour, duree_en_heures, prix, note, nbr_inscrit, etat, date_pub, categories_id) VALUES

('Introduction au C', 'Apprendre les bases du langage C.', 'Ahmed Ali', 'debutant', 'fr', 12, 0, 4.5, 120, 'publie', '2026-01-10', 1),
('Python débutant', 'Découvrir la programmation avec Python.', 'Sara Amrani', 'debutant', 'fr', 15, 200.00, 4.8, 250, 'publie', '2026-02-05', 1),
('JavaScript moderne', 'Maîtriser les bases de JavaScript.', 'Youssef Karim', 'intermediaire', 'fr', 20, 250.00, 4.6, 180, 'publie', '2026-03-12', 1),
('Programmation avancée en C', 'Approfondir les concepts du langage C.', 'Omar Naji', 'avance', 'fr', 25, 300.00, NULL, 0, 'brouillon', NULL, 1),
('Python et les fichiers', 'Manipuler les fichiers avec Python.', 'Sara Amrani', 'intermediaire', 'en', 10, 180.00, 4.2, 90, 'publie', '2026-04-01', 1),

-- Web Design (catégorie 2)
('HTML et CSS', 'Créer des pages web avec HTML et CSS.', 'Salma Idrissi', 'debutant', 'fr', 18, 0, 4.7, 300, 'publie', '2026-01-15', 2),
('Figma débutant', 'Apprendre à créer des maquettes avec Figma.', 'Lina Haddad', 'debutant', 'fr', 8, 100.00, 4.4, 150, 'publie', '2026-02-20', 2),
('Responsive Design', 'Créer des interfaces adaptées aux écrans.', 'Salma Idrissi', 'intermediaire', 'fr', 12, 170.00, 4.5, 110, 'publie', '2026-03-15', 2),
('UI Design avancé', 'Concevoir des interfaces utilisateur avancées.', 'Lina Haddad', 'avance', 'en', 16, 220.00, NULL, 0, 'brouillon', NULL, 2),

-- Base de données (catégorie 3)
('MySQL débutant', 'Découvrir les bases de MySQL.', 'Mehdi Rami', 'debutant', 'fr', 14, 0, 4.8, 210, 'publie', '2026-01-20', 3),
('SQL avancé', 'Maîtriser les requêtes SQL avancées.', 'Mehdi Rami', 'avance', 'fr', 20, 280.00, 4.6, 130, 'publie', '2026-02-25', 3),
('Modélisation ERD', 'Apprendre à concevoir un modèle de données.', 'Nadia Fassi', 'intermediaire', 'fr', 10, 150.00, 4.3, 85, 'publie', '2026-03-18', 3),
('MongoDB', 'Découvrir les bases de données NoSQL.', 'Nadia Fassi', 'intermediaire', 'en', 15, 230.00, NULL, 0, 'brouillon', NULL, 3),

-- Cybersécurité (catégorie 4)
('Introduction à la cybersécurité', 'Comprendre les principes de sécurité informatique.', 'Karim Saidi', 'debutant', 'fr', 10, 0, 4.5, 140, 'publie', '2026-01-25', 4),
('Sécurité des réseaux', 'Découvrir les principes de sécurité réseau.', 'Karim Saidi', 'intermediaire', 'fr', 18, 250.00, 4.7, 100, 'publie', '2026-03-05', 4),
('Protection des données', 'Comprendre les bonnes pratiques de protection.', 'Hiba Mansour', 'debutant', 'ar', 8, 120.00, NULL, 0, 'publie', '2026-05-15', 4),

-- Intelligence artificielle (catégorie 5)
('Introduction à l IA', 'Découvrir les concepts de l intelligence artificielle.', 'Amine Berrada', 'debutant', 'fr', 12, 200.00, 4.6, 190, 'publie', '2026-02-01', 5),
('Machine Learning', 'Découvrir les bases du Machine Learning.', 'Amine Berrada', 'intermediaire', 'en', 22, 350.00, 4.9, 160, 'publie', '2026-04-10', 5),
('Deep Learning', 'Comprendre les réseaux de neurones.', 'Meryem Zaki', 'avance', 'en', 30, 400.00, NULL, 0, 'brouillon', NULL, 5),
('Python pour IA', 'Utiliser Python pour des projets d IA.', 'Meryem Zaki', 'intermediaire', 'fr', 16, 240.00, 4.4, 95, 'publie', '2026-05-01', 5),

-- Marketing digital (catégorie 6)
('Marketing digital débutant', 'Découvrir les bases du marketing digital.', 'Imane Tazi', 'debutant', 'fr', 10, 0, 4.3, 170, 'publie', '2026-01-30', 6),
('SEO et référencement', 'Améliorer la visibilité des sites web.', 'Imane Tazi', 'intermediaire', 'fr', 12, 180.00, 4.6, 125, 'publie', '2026-03-20', 6),
('Social Media Marketing', 'Gérer les réseaux sociaux pour une marque.', 'Yassine Boulah', 'debutant', 'en', 8, 140.00, 4.2, 80, 'publie', '2026-04-15', 6),
('Content Marketing', 'Créer une stratégie de contenu digital.', 'Yassine Boulah', 'avance', 'fr', 15, 220.00, NULL, 0, 'publie', '2026-06-15', 6);

-- SELECT COUNT (*) AS nbr_categories FROM categories;
-- SELECT COUNT (*) AS nbr_courses FROM courses;
-- SELECT * FROM courses;
-- SELECT * FROM categories;
