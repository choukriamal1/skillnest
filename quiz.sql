-- 1. Entité et attribut : 0/1. Tu as inversé.

-- Une entité devient une table (courses, categories).
-- Un attribut devient une colonne (id, prix, etat).
-- Une ligne est un enregistrement : un cours précis, par exemple « Python débutant ».

-- Pour t'en souvenir, la table est la fiche type et les colonnes sont les champs à remplir sur cette fiche.

-- 2. PRIMARY KEY, UNIQUE, FOREIGN KEY : 0,5/1.

-- La PRIMARY KEY identifie chaque ligne (pas « un tableau ») de façon unique. Il y en a une seule par table, et elle n'est jamais NULL.
-- UNIQUE interdit les doublons dans une colonne. Contrairement à la clé primaire, on peut en mettre sur plusieurs colonnes de la même table (titre et nom, par exemple).
-- Ta réponse sur la FOREIGN KEY est juste : en 1:N, elle se place dans la table du côté N (courses.categories_id).
-- AUTO_INCREMENT est une autre notion. Elle fait générer l'id automatiquement (1, 2, 3...). Elle ne signifie pas « clé étrangère ».

-- NULL veut dire « valeur inconnue ». Un cours peut ne pas encore avoir de note (brouillon, aucun avis), donc note accepte NULL.
-- Un cours a toujours un prix, et 0 s'il est gratuit. Donc prix est NOT NULL DEFAULT 0.

-- 4. COUNT(*) et COUNT(note) : Pour COUNT(*), c'est juste : il compte toutes les lignes. Pour COUNT(note), la précision manquante est qu'il compte seulement les lignes où note n'est pas NULL. Avec ton seed, COUNT(*) donne 24 lignes, alors que COUNT(note) en donne moins, car les brouillons n'ont pas de note.

-- 5. Prix moyen avec WHERE prix > 0 : les cours gratuits (prix = 0) font baisser la moyenne. Avec le filtre, on obtient le prix moyen des cours payants.

-- 7. Image, conteneur, volume : 
-- L'image est le modèle en lecture seule (ici mysql), téléchargé avec un pull, avec une version précise.
-- Le conteneur est une instance créée à partir de l'image (skillnest-db). Il peut être en marche ou arrêté, c'est juste.
-- le volume. C'est un espace de stockage séparé qui garde les données même si le conteneur est supprimé. C'est pour cela que docker compose down -v vide la base.

-- 8. utf8mb4 :Les accents et l'arabe, c'est juste. Il manquait le symptôme visible : é s'affiche Ã© et l'arabe apparaît en ????


use skillnest;
-- Situation 1 : Nouveau contenu. Tu dois ajouter la catégorie « Réseaux », puis le cours « Introduction à Cisco » (débutant, anglais, 14 h, 180 DH, brouillon) dans cette catégorie. Écris les requêtes dans le bon ordre et explique pourquoi cet ordre.
INSERT INTO categories(nom, description_categorie) VALUES 
('Résseaux', 'Apprentissage reseaux');

INSERT INTO courses(titre, description_cour, formateur,  niveau, language_cour, duree_en_heures, prix, etat, categories_id) VALUES
('Introduuction à Cisco', 'desc', 'said','debutant', 'en', 14 , 180, 'brouillon', (SELECT id FROM categories WHERE nom ='Réseaux'));


--j ai remplie le tableau categories en premier puisqu son cle etrangere et dans courses on a besoin de lui pour pousher le cour reseaux
-- Situation 2 : Soldes. La direction applique 15 % de réduction sur tous les cours de la catégorie « Intelligence artificielle ». Écris la requête, puis explique ce qui se passe si quelqu'un l'exécute deux fois par erreur.

SELECT titre, prix FROM courses 
WHERE categories_id=(SELECT id FROM categories WHERE nom='Intelligence artificielle');
UPDATE courses 
SET prix = prix - (prix*0.15)
WHERE categories_id=(SELECT id FROM categories WHERE nom='Intelligence artificielle');
-- la réduction se cumule sur le prix déjà réduit


-- Combien de cours sont publiés ? Nomme la colonne nbr_pub.
-- Quel est le prix moyen des cours payants (prix > 0), arrondi à 2 décimales ? Nomme-la moyen_prix.
-- Affiche le prix le plus haut et le prix le plus bas en une seule requête, avec les alias plus_haut et plus_bas.
-- Affiche le nombre de cours par niveau (niveau, nbr_cours).
-- Affiche, pour chaque formateur, son nombre de cours publiés et son total d'inscrits, uniquement pour ceux qui ont au moins 2 cours publiés, triés du plus d'inscrits au moins d'inscrits.


use skillnest;
SELECT titre, formateur, prix FROM courses;

SELECT titre, language_cour, prix FROM courses WHERE etat='publie' AND niveau='debutant'AND language_cour IN ('ar', 'en') AND prix BETWEEN 100 AND 200;

SELECT titre, note 
FROM courses WHERE etat='publie' AND  note IS NOT NULL
ORDER BY note DESC 
LIMIT 3;

SELECT titre FROM courses WHERE titre LIKE '%Python%';


-- Combien de cours sont publiés ? Nomme la colonne nbr_pub.
-- Quel est le prix moyen des cours payants (prix > 0), arrondi à 2 décimales ? Nomme-la moyen_prix.
-- Affiche le prix le plus haut et le prix le plus bas en une seule requête, avec les alias plus_haut et plus_bas.
-- Affiche le nombre de cours par niveau (niveau, nbr_cours).
-- Affiche, pour chaque formateur, son nombre de cours publiés 
-- et son total d'inscrits, uniquement pour ceux qui ont au moins 2 cours publiés, triés du plus d'inscrits au moins d'inscrits.

SELECT COUNT(*) AS nbr_pub FROM courses WHERE etat='publie';

SELECT ROUND(AVG(prix), 2) AS moyen_prix FROM courses WHERE prix>0 ;

SELECT MAX(prix) AS plus_haut, MIN(prix) AS plus_bas FROM courses;

SELECT niveau, COUNT(*) AS nbr_cours FROM courses GROUP BY niveau;

SELECT formateur, COUNT(*) AS cours_publies, SUM(nbr_inscrit) AS total_inscrits
FROM courses 
WHERE etat='publie'
GROUP BY formateur 
HAVING COUNT(*)>=2
ORDER BY total_inscrits DESC;

-- Ajoute la catégorie « Mobile » (avec une description), puis le cours « Flutter débutant » (formateur de ton choix, débutant, fr, 12 h, 150 DH, brouillon) dans cette catégorie. Récupère l'id de la catégorie avec une sous-requête.
-- Publie le cours « Flutter débutant » avec la date d'aujourd'hui. Fais d'abord le SELECT de vérification.
-- Ajoute 1 inscrit au cours « Python débutant » (cible-le par son titre).
-- Applique 10 % de réduction sur tous les cours du formateur « Sara Amrani ».
-- Supprime le cours « MongoDB ». Fais d'abord le SELECT de vérification.
-- Écris la requête qui supprime la catégorie « Web Design », puis explique en une phrase pourquoi MySQL la refuse et ce qu'il faudrait faire pour la supprimer.
-- Sans l'exécuter, dis quelle erreur MySQL renverrait pour un cours inséré avec note = 7, et quelle contrainte en est la cause.

INSERT INTO categories(nom, description_categorie) VALUES
('Mobile', 'mobile developement');

INSERT INTO courses(titre, description_cour, formateur, niveau, language_cour, duree_en_heures, prix, etat, categories_id) VALUES 
('Flutter débutant', 'new course', 'Saidon lkbidi', 'debutant', 'fr', 12, 150, 'brouillon', (SELECT id FROM categories WHERE nom ='Mobile'));

SELECT * FROM courses WHERE titre='Flutter débutant';
UPDATE courses SET etat='publie', date_pub = CURDATE() WHERE titre='Flutter débutant';

UPDATE courses SET nbr_inscrit = nbr_inscrit +1 WHERE titre = 'Python débutant';

UPDATE courses SET prix = prix - prix*0.1 WHERE formateur = 'Sara Amrani';


SELECT * FROM courses WHERE titre = 'MongoDB';
DELETE FROM courses WHERE titre = 'MongoDB';

DELETE FROM courses WHERE categories_id = (SELECT id FROM categories WHERE nom='Web Design');
DELETE FROM categories WHERE nom = 'Web Design';
-- on a deja ON DELETE RESTRINCT   donc mysql on ne peut pas supprimer 

-- note dans check note<=5  Check constraint 'courses_chk_N' 


un etidiant peut avoir plusieurs courses et un cour peut avoir plusieurs etudiant donc il faut ajouter un tableau etudiant de fkcourses n:N
CREATE TABLE etudiants {
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE
};

CREATE TABLE inscriptions {
    etudiant_id INT NOT NULL,
    course_id INT NOT NULL,
    date_inscription DATE NOT NULL DEFAULT CURDATE(),
 PRIMARY KEY (etudiant_id, course_id),
    FOREIGN KEY (etudiant_id) REFERENCES etudiants(id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE RESTRICT ON UPDATE CASCADE
};

SELECT formateur, COUNT(*) AS nbr_cours, SUM(nbr_inscrit) AS total_inscrits
FROM courses
WHERE etat='publie' AND prix>0
GROUP BY formateur 
HAVING nbr_cours >= 2, 
ORDER BY total_inscrits DESC
LIMIT 3;


SELECT categories_id, COUNT(*) AS nbr_cours, SUM(nbr_inscrit) AS total_inscrits
FROM courses
WHERE etat='publie'
GROUP BY categories_id
HAVING total_inscrit>=300
ORDER BY total_inscrit DESC 
LIMIT 2;