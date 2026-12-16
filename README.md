**Voici mes notes et documentation durant le breif**
            
            SQL; Structured Query Language (Langage de requête structurée)

1. Modélisation de la base de données (ERD / UML)
Avant de créer une base de données, on dessine son organisation.
Entité : devient une table (Étudiant, Cours…).
Attribut : devient une colonne (nom, email…).
Types de données :
  - INT : nombre entier.
  - VARCHAR : texte.
  - DATE : date.
  - DECIMAL : nombre décimal.

Les relations entre tables :
1:1 : un étudiant -> une carte.
1:N : une classe -> plusieurs étudiants.
N:N : plusieurs étudiants -> plusieurs cours.
Les clés :
 PRIMARY KEY : identifiant unique d'une ligne.
 FOREIGN KEY : permet de relier deux tables.

Les contraintes SQL :
Contrainte ---> Rôle
NOT NULL ---> Champ obligatoire
UNIQUE ---> Valeur unique
DEFAULT ---> Valeur par défaut
CHECK ---> Vérifie une condition
PRIMARY KEY ---> Identifiant unique
FOREIGN KEY ---> Référence une autre table

SQL est le langage qui permet de manipuler les données.

Les commandes principales :
CREATE DATABASE ---> Créer une base
CREATE TABLE ---> Créer une table
ALTER TABLE ---> Modifier une table
INSERT ---> Ajouter
SELECT ---> Lire
UPDATE ---> Modifier
DELETE ---> Supprimer

C'est le CRUD :
- C = Create - R = Read - U = Update - D = Delete

Les requêtes avancées :
WHERE ---> Filtrer
ORDER BY ---> Trier
LIMIT ---> Limiter les résultats
JOIN ---> Relier plusieurs tables
GROUP BY ---> Regrouper
COUNT ---> Compter
SUM ---> Calculer une somme

MySQL est un système de gestion de base de données relationnelle

PHP : programmation Backend
PHP est un langage qui s'exécute côté serveur.

Il permet de :
Recevoir les données des formulaires.
Communiquer avec la base de données.
Ajouter, afficher, modifier et supprimer des données.
Les notions à connaître :
- Variables : $nom = "Sara";
- Conditions : if / else.
- Boucles : for / while.
- Tableaux.
- Fonctions.

Les superglobales :
Variable
$_GET	Récupérer les données dans l'URL
$_POST	Récupérer les données envoyées par formulaire
$_SERVER	Récupérer les informations de la requête
$_SESSION	Garder les informations de l'utilisateur

Connexion à la base de données :
- mysqli_connect : méthode de connexion.
- PDO : méthode plus moderne et plus sûre, utilisée par défaut.

Sécurité et bonnes pratiques
L'objectif est de protéger les données et l'application.
Fonction
Requêtes préparées PDO	Éviter les injections SQL
filter_var()	        Valider les données
htmlspecialchars()	Échapper les données affichées
password_hash()	        Sécuriser les mots de passe
password_verify()	Vérifier les mots de passe

Il faut aussi organiser le code en trois parties :
1. Connexion à la base de données.
2. Logique et traitements.
3. Affichage HTML.

. Docker : préparer l'environnement de travail
docker to MySQL database
Docker permet d'exécuter des logiciels dans des conteneurs déjà configurés, sans devoir tout installer manuellement.

Les 3 logiciels nécessaires :
- PHP : exécuter le code Backend.
- MySQL : stocker les données.
- phpMyAdmin : visualiser et gérer la base de données avec une interface graphique.

Chaque fichier a un rôle :
- Dockerfile : configure PHP et ses extensions MySQL.
- docker-compose.yml : lance PHP, MySQL et phpMyAdmin.
- init.sql : crée une table de test et ajoute deux utilisateurs.
- index.php : vérifie la connexion entre PHP et MySQL.

. Commandes Docker à mémoriser
docker compose up -d	Démarrer les conteneurs
docker compose down	Arrêter les conteneurs
docker compose ps	Voir les conteneurs actifs
docker compose logs mysql	Voir les logs de MySQL
docker compose up -d --build	Reconstruire et démarrer
Attention : docker compose down -v supprime également les volumes et donc les données sauvegardées.

***********************************************************************************************************

--Le prix d'un cours : 19.99 DH.
**Avec FLOAT, MySQL peut stocker une valeur très légèrement différente, à cause de son fonctionnement approximatif.
**Avec DECIMAL(8,2), la valeur est conservée exactement : 19.99.

--ENUM('a','b','c') : une liste fermée. Toute autre valeur est refusée.

--FOREIGN KEY (col) REFERENCES parent(id) : la valeur de col doit exister dans la table parent.

--La FK a exactement le même type que la PK qu'elle vise ( INT ↔ INT ), et la table parent se crée avant.

-- ON DELETE RESTRICT : impossible de supprimer un parent qui a encore des enfants.
-- ON UPDATE CASCADE : si l'id du parent change, les enfants suivent automatiquement.
-- DESCRIBE affiche MUL sur une FK ; 
-- SHOW CREATE TABLE montre la contrainte complète.

Docker permet de lancer une application dans un environnement isolé appelé conteneur.

Dans notre projet :
- Docker : l'outil qui gère les conteneurs.
- Image MySQL : le modèle qui permet de créer le conteneur.
- Conteneur skillnest-db : notre serveur MySQL en fonctionnement.
- Volume Docker : permet de conserver les données de la base.

ERD signifie Entity Relationship Diagram.
Créer un ERD avec DBML  -->  Nous avons utilisé le langage DBML dans dbdiagram.io.

MySQL est un système de gestion de bases de données relationnelles (SGBDR).
SQL signifie Structured Query Language. C'est le langage utilisé pour communiquer avec MySQL.

Créer une base avec UTF-8
utf8mb4 : permet d'enregistrer correctement les accents, l'arabe et les caractères spéciaux.

FLOAT : stocke une valeur approximative.

