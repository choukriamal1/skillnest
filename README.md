# SkillNest — Base de données d'une plateforme de cours en ligne

## 1. Présentation

**SkillNest** est une plateforme de cours en ligne. Ce projet crée et exploite sa base de données :

- modélisation (ERD) ;
- création des tables avec contraintes ;
- insertion de données de test ;
- requêtes de lecture, statistiques et opérations CRUD ;
- environnement exécuté dans **Docker**.

Règle métier : **une catégorie contient plusieurs cours, un cours appartient à une seule catégorie** (relation 1:N).

## 2. Technologies

| Outil | Rôle |
|---|---|
| **MySQL** | SGBDR : stocke les données |
| **SQL** | Langage pour communiquer avec MySQL |
| **Docker** | Exécute MySQL dans un conteneur isolé (`skillnest-db`) |
| **DBML / dbdiagram.io** | Dessiner l'ERD |
| **utf8mb4** | Encodage : accents, arabe, caractères spéciaux |
| **Git / GitHub** | Versionner le projet |

## 3. Structure du projet

```
skillnest/
├── schema.sql        # Création de la base et des tables
├── seed.sql          # Données de test (catégories + cours)
├── queries.sql       # Requêtes de lecture (SELECT, WHERE, ORDER BY...)
├── statistique.sql   # Agrégations (COUNT, SUM, AVG, GROUP BY, HAVING)
├── crud.sql          # INSERT, UPDATE, DELETE + tests de contraintes
└── README.md
```

## 4. Ordre d'exécution des scripts

| Ordre | Script | Pourquoi |
|---|---|---|
| 1 | `schema.sql` | Crée la base et les tables (`categories` avant `courses`) |
| 2 | `seed.sql` | Remplit les tables |
| 3 | `queries.sql` | Lecture simple |
| 4 | `statistique.sql` | Calculs et regroupements |
| 5 | `crud.sql` | Modifie les données (en dernier) |

> **Attention :** `crud.sql` **modifie et supprime** des données (par exemple le cours `id = 3`, « JavaScript moderne »). Si tu le relances, les résultats de `queries.sql` et `statistique.sql` changent. Pour repartir de zéro : relance `schema.sql` (il fait un `DROP DATABASE`), puis `seed.sql`.

Exécution d'un script depuis le terminal (PowerShell ou Git Bash) :

```bash
docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < schema.sql
docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < seed.sql
docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < queries.sql
docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < statistique.sql
docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < crud.sql
```

`-i` = lit le fichier redirigé avec `<`. Pour une session interactive, utilise `-it`.

## 5. ERD (modèle de données)

```mermaid
erDiagram
    categories ||--o{ courses : "contient"
    categories {
        INT id PK
        VARCHAR nom UK
        TEXT description_categorie
        DATE created_at
    }
    courses {
        INT id PK
        VARCHAR titre UK
        TEXT description_cour
        VARCHAR formateur
        ENUM niveau
        ENUM language_cour
        DECIMAL duree_en_heures
        DECIMAL prix
        DECIMAL note
        INT nbr_inscrit
        ENUM etat
        DATE date_pub
        INT categories_id FK
    }
```

Version DBML (pour dbdiagram.io) :

```dbml
Table categories {
  id int [pk, increment]
  nom varchar(100) [not null, unique]
  description_categorie text
  created_at date [not null]
}

Table courses {
  id int [pk, increment]
  titre varchar(100) [not null, unique]
  description_cour text [not null]
  formateur varchar(20) [not null]
  niveau enum('debutant','intermediaire','avance') [not null]
  language_cour enum('fr','ar','en') [not null, default: 'fr']
  duree_en_heures decimal(5,2) [not null]
  prix decimal(10,2) [not null, default: 0]
  note decimal(4,2)
  nbr_inscrit int [not null, default: 0]
  etat enum('publie','brouillon') [not null, default: 'brouillon']
  date_pub date
  categories_id int [not null]
}

Ref: courses.categories_id > categories.id
```

## 6. Description des tables

### Table `categories`

| Colonne | Type | Contraintes | Rôle |
|---|---|---|---|
| `id` | INT | PRIMARY KEY, AUTO_INCREMENT | Identifiant unique |
| `nom` | VARCHAR(100) | NOT NULL, UNIQUE | Nom de la catégorie (pas de doublon) |
| `description_categorie` | TEXT | — | Description |
| `created_at` | DATE | NOT NULL, DEFAULT date du jour | Date de création |

### Table `courses`

| Colonne | Type | Contraintes | Rôle |
|---|---|---|---|
| `id` | INT | PRIMARY KEY, AUTO_INCREMENT | Identifiant unique |
| `titre` | VARCHAR(100) | NOT NULL, UNIQUE | Titre du cours |
| `description_cour` | TEXT | NOT NULL | Description |
| `formateur` | VARCHAR(20) | NOT NULL | Nom du formateur |
| `niveau` | ENUM('debutant','intermediaire','avance') | NOT NULL | Niveau |
| `language_cour` | ENUM('fr','ar','en') | NOT NULL, DEFAULT 'fr' | Langue |
| `duree_en_heures` | DECIMAL(5,2) | NOT NULL, CHECK > 0 | Durée |
| `prix` | DECIMAL(10,2) | NOT NULL, DEFAULT 0, CHECK >= 0 | Prix en DH |
| `note` | DECIMAL(4,2) | NULL, CHECK entre 0 et 5 | Note moyenne (vide si pas encore noté) |
| `nbr_inscrit` | INT | NOT NULL, DEFAULT 0, CHECK >= 0 | Nombre d'inscrits |
| `etat` | ENUM('publie','brouillon') | NOT NULL, DEFAULT 'brouillon' | État de publication |
| `date_pub` | DATE | NULL | Date de publication |
| `categories_id` | INT | NOT NULL, FOREIGN KEY → `categories(id)` | Catégorie du cours |

**Clé étrangère :** `ON DELETE RESTRICT` (impossible de supprimer une catégorie qui a des cours) et `ON UPDATE CASCADE` (si l'id d'une catégorie change, les cours suivent).

**Pourquoi `DECIMAL` et pas `FLOAT` pour le prix ?** `FLOAT` est approximatif : 19.99 peut être stocké très légèrement différent. `DECIMAL(8,2)` garde la valeur exacte.

## 7. Commandes Docker

### Docker en général

| Commande | Rôle |
|---|---|
| `docker info` | Vérifie que le moteur Docker tourne |
| `docker ps` | Conteneurs en cours d'exécution |
| `docker ps -a` | Tous les conteneurs (même arrêtés) |
| `docker start skillnest-db` | Démarre le conteneur |
| `docker stop skillnest-db` | Arrête le conteneur |
| `docker logs skillnest-db` | Affiche les logs |
| `docker exec -it skillnest-db mysql -u root -proot skillnest` | Ouvre le client MySQL dans le conteneur |
| `docker exec -i skillnest-db mysqladmin -u root -proot ping` | Vérifie que MySQL répond (`mysqld is alive`) |

### Docker Compose

| Commande | Rôle |
|---|---|
| `docker compose up -d` | Démarrer les conteneurs en arrière-plan |
| `docker compose down` | Arrêter et supprimer les conteneurs |
| `docker compose ps` | Voir les conteneurs actifs |
| `docker compose logs mysql` | Logs du service MySQL |
| `docker compose up -d --build` | Reconstruire puis démarrer |

> `docker compose down -v` supprime aussi les **volumes**, donc **toutes les données** de la base.

### Vocabulaire

- **Docker** : outil qui gère les conteneurs.
- **Image MySQL** : le modèle à partir duquel on crée le conteneur.
- **Conteneur `skillnest-db`** : notre serveur MySQL en fonctionnement.
- **Volume** : espace qui conserve les données même si le conteneur est supprimé.

**Problème fréquent :** l'erreur `failed to connect to the docker API ... dockerDesktopLinuxEngine` signifie que Docker Desktop n'est pas démarré. Lance-le, attends « Engine running », vérifie avec `docker info`.

## 8. Commandes MySQL utiles

| Commande | Rôle |
|---|---|
| `SHOW DATABASES;` | Liste les bases |
| `USE skillnest;` | Sélectionne la base |
| `SELECT DATABASE();` | Affiche la base active |
| `SHOW TABLES;` | Liste les tables |
| `DESCRIBE courses;` | Structure d'une table (`MUL` = clé étrangère) |
| `SHOW CREATE TABLE courses;` | Code complet de création, contraintes incluses |
| `exit` | Quitter le client MySQL |

Création de la base avec le bon encodage :

```sql
CREATE DATABASE skillnest CHARACTER SET utf8mb4;
```

## 9. Requêtes expliquées

### 9.1 Lecture simple (`queries.sql`)

```sql
-- Toutes les catégories
SELECT * FROM categories;

-- Certaines colonnes seulement
SELECT titre, formateur, prix FROM courses;

-- Cours publiés, gratuits, débutants, en français
SELECT titre FROM courses
WHERE etat = 'publie' AND prix = 0 AND niveau = 'debutant' AND language_cour = 'fr';

-- Entre deux valeurs + texte + liste de valeurs
SELECT prix, titre, language_cour FROM courses
WHERE prix BETWEEN 100 AND 300
  AND titre LIKE '%JavaScript%'
  AND language_cour IN ('fr', 'en');

-- Les 5 plus récents
SELECT * FROM courses ORDER BY date_pub DESC LIMIT 5;

-- Top 5 des mieux notés
SELECT titre, note FROM courses WHERE note IS NOT NULL ORDER BY note DESC LIMIT 5;

-- Formateurs ayant au moins un cours sans note
SELECT DISTINCT formateur FROM courses WHERE note IS NULL;
```

| Mot-clé | Sens |
|---|---|
| `WHERE` | Filtrer les lignes |
| `AND` / `OR` | Combiner des conditions |
| `BETWEEN a AND b` | Entre a et b (bornes incluses) |
| `LIKE '%mot%'` | Contient « mot » (`%` = n'importe quels caractères) |
| `IN (...)` | Égal à l'une des valeurs |
| `IS NULL` / `IS NOT NULL` | Vide / non vide (jamais `= NULL`) |
| `ORDER BY ... DESC` | Trier (décroissant) |
| `LIMIT n` | Garder n lignes |
| `DISTINCT` | Supprimer les doublons |

### 9.2 Statistiques (`statistique.sql`)

```sql
-- Nombre de cours publiés
SELECT COUNT(*) AS nbr_pub FROM courses WHERE etat = 'publie';

-- Prix moyen des cours payants
SELECT ROUND(AVG(prix), 2) AS moyen_prix FROM courses WHERE prix > 0;

-- Prix le plus haut et le plus bas
SELECT MAX(prix) AS plus_haut, MIN(prix) AS plus_bas FROM courses;

-- Total des inscrits et chiffre d'affaires théorique
SELECT SUM(nbr_inscrit) AS total_inscrit,
       SUM(prix * nbr_inscrit) AS chiffre_affaires
FROM courses;

-- Nombre de cours par niveau
SELECT niveau, COUNT(*) AS nbr_cours FROM courses GROUP BY niveau;

-- Inscrits par formateur, du plus suivi au moins suivi
SELECT formateur, SUM(nbr_inscrit) AS suivies
FROM courses GROUP BY formateur ORDER BY suivies DESC;

-- Formateurs avec au moins 3 cours publiés
SELECT formateur, COUNT(*) AS nbr_marche
FROM courses
WHERE etat = 'publie'
GROUP BY formateur
HAVING nbr_marche >= 3;
```

| Fonction | Rôle |
|---|---|
| `COUNT(*)` | Compter les lignes |
| `SUM(col)` | Additionner |
| `AVG(col)` | Moyenne |
| `MIN` / `MAX` | Plus petit / plus grand |
| `ROUND(x, 2)` | Arrondir à 2 décimales |
| `GROUP BY` | Regrouper les lignes |

**`WHERE` ou `HAVING` ?**

- `WHERE` filtre les **lignes**, avant le regroupement.
- `HAVING` filtre les **groupes**, après `GROUP BY` (il sert avec `COUNT`, `SUM`...).

**Ordre d'écriture d'une requête :**

```
SELECT → FROM → WHERE → GROUP BY → HAVING → ORDER BY → LIMIT
```

**Alias :** un alias défini dans le `SELECT` (`total_inscrit`) ne peut pas être réutilisé dans le même `SELECT`. Utilise la vraie colonne (`nbr_inscrit`).

### 9.3 CRUD (`crud.sql`)

| Lettre | Commande | Exemple |
|---|---|---|
| **C**reate | `INSERT` | `INSERT INTO courses (...) VALUES (...);` |
| **R**ead | `SELECT` | `SELECT * FROM courses WHERE id = 4;` |
| **U**pdate | `UPDATE` | `UPDATE courses SET etat = 'publie', date_pub = CURDATE() WHERE id = 4;` |
| **D**elete | `DELETE` | `DELETE FROM courses WHERE id = 3;` |

```sql
-- Ajouter un inscrit
UPDATE courses SET nbr_inscrit = nbr_inscrit + 1 WHERE id = 1;

-- Réduction de 20 %
UPDATE courses SET prix = prix - (prix * 0.2) WHERE id = 2;
```

> **Toujours mettre un `WHERE`** avec `UPDATE` et `DELETE`, sinon **toutes** les lignes sont modifiées ou supprimées. Bonne habitude : faire un `SELECT` avec le même `WHERE` avant.
>
> Chaque exécution d'un `UPDATE` s'applique de nouveau : relancer la réduction de 20 % sur le cours 2 donne `200 → 160 → 128`.

### 9.4 Tests de contraintes

| Test | Erreur obtenue | Explication |
|---|---|---|
| Supprimer la catégorie 1 (qui a des cours) | Cannot delete or update a parent row | `ON DELETE RESTRICT` protège la relation |
| Insérer un cours avec `duree_en_heures = 0` | Check constraint 'courses_chk_1' is violated | `CHECK(duree_en_heures > 0)` |
| Insérer une catégorie « Programmation » en double | Duplicate entry ... for key 'categories.nom' | `UNIQUE` interdit les doublons |

## 10. Fiche de révision

### Modélisation

- **Entité** → table ; **attribut** → colonne.
- **Relations :** 1:1 (étudiant → carte), 1:N (classe → étudiants), N:N (étudiants ↔ cours, avec table intermédiaire).
- **PRIMARY KEY** : identifiant unique d'une ligne. **FOREIGN KEY** : relie deux tables.
- La FK a **le même type** que la PK qu'elle vise, et la table parent se crée **avant**.

### Types de données

| Type | Usage |
|---|---|
| `INT` | Nombre entier |
| `DECIMAL(p,s)` | Nombre décimal exact (prix) |
| `FLOAT` | Décimal approximatif (à éviter pour l'argent) |
| `VARCHAR(n)` | Texte court |
| `TEXT` | Texte long |
| `DATE` | Date |
| `ENUM('a','b')` | Liste fermée de valeurs |

### Contraintes

| Contrainte | Rôle |
|---|---|
| `NOT NULL` | Champ obligatoire |
| `UNIQUE` | Valeur unique |
| `DEFAULT` | Valeur par défaut |
| `CHECK` | Vérifie une condition |
| `PRIMARY KEY` | Identifiant unique |
| `FOREIGN KEY` | Référence une autre table |

### Commandes SQL

| Catégorie | Commandes |
|---|---|
| Structure | `CREATE DATABASE`, `CREATE TABLE`, `ALTER TABLE`, `DROP` |
| Données | `INSERT`, `SELECT`, `UPDATE`, `DELETE` |
| Requêtes avancées | `WHERE`, `ORDER BY`, `LIMIT`, `JOIN`, `GROUP BY`, `HAVING`, `COUNT`, `SUM` |

### Pour aller plus loin : JOIN

```sql
-- Chaque cours avec le nom de sa catégorie
SELECT c.titre, c.prix, cat.nom AS categorie
FROM courses c
JOIN categories cat ON c.categories_id = cat.id;

-- Nombre de cours par catégorie
SELECT cat.nom, COUNT(*) AS nbr_cours
FROM categories cat
JOIN courses c ON c.categories_id = cat.id
GROUP BY cat.nom;
```

### Questions pour t'auto-évaluer

1. Pourquoi `DECIMAL` plutôt que `FLOAT` pour un prix ?
2. Que fait `ON DELETE RESTRICT` ? Et `ON UPDATE CASCADE` ?
3. Quelle différence entre `WHERE` et `HAVING` ?
4. Pourquoi écrire `IS NULL` et non `= NULL` ?
5. Pourquoi `categories` est-elle créée avant `courses` ?
6. Que supprime `docker compose down -v` ?
7. À quoi sert `utf8mb4` ?

## 12. Réponses aux questions d'auto-évaluation

### 1. Pourquoi `DECIMAL` plutôt que `FLOAT` pour un prix ?

`FLOAT` stocke une valeur **approximative** : 19.99 peut être enregistré avec une très légère différence, et les erreurs s'accumulent dans les calculs (`SUM`, `prix * nbr_inscrit`). `DECIMAL(10,2)` stocke la valeur **exacte** (19.99 reste 19.99). Pour l'argent, on utilise toujours `DECIMAL`.

### 2. Que fait `ON DELETE RESTRICT` ? Et `ON UPDATE CASCADE` ?

| Option | Effet | Exemple dans SkillNest |
|---|---|---|
| `ON DELETE RESTRICT` | Interdit de supprimer un parent qui a encore des enfants | Impossible de supprimer une catégorie qui contient des cours (erreur de clé étrangère) |
| `ON UPDATE CASCADE` | Si l'id du parent change, les enfants sont mis à jour automatiquement | Si `categories.id` passe de 1 à 10, tous les `courses.categories_id` suivent |

### 3. Quelle différence entre `WHERE` et `HAVING` ?

| | `WHERE` | `HAVING` |
|---|---|---|
| Filtre | les **lignes** | les **groupes** |
| Moment | **avant** `GROUP BY` | **après** `GROUP BY` |
| Fonctions d'agrégation | non (`COUNT`, `SUM`...) | oui |

```sql
SELECT formateur, COUNT(*) AS nbr_marche
FROM courses
WHERE etat = 'publie'      -- filtre les lignes
GROUP BY formateur
HAVING nbr_marche >= 3;    -- filtre les groupes
```

### 4. Pourquoi écrire `IS NULL` et non `= NULL` ?

`NULL` signifie « valeur inconnue ». Une comparaison avec `NULL` (`= NULL`) ne renvoie ni vrai ni faux, mais `NULL`, donc **aucune ligne** n'est retournée. Il faut utiliser l'opérateur dédié :

```sql
SELECT titre FROM courses WHERE note IS NULL;       -- cours sans note
SELECT titre FROM courses WHERE note IS NOT NULL;   -- cours notés
```

### 5. Pourquoi `categories` est-elle créée avant `courses` ?

`courses` contient une clé étrangère `categories_id` qui référence `categories(id)`. MySQL vérifie que la table référencée **existe déjà** au moment de créer la clé étrangère. La table **parent** (`categories`) se crée donc avant la table **enfant** (`courses`). C'est aussi pour cela que `seed.sql` insère les catégories avant les cours. La suppression suit l'ordre inverse : d'abord les cours, ensuite les catégories.

### 6. Que supprime `docker compose down -v` ?

- `docker compose down` : arrête et supprime les **conteneurs** et le réseau, mais **garde les volumes**, donc les données de la base.
- `docker compose down -v` : supprime **aussi les volumes**, donc **toutes les données sauvegardées**. Au prochain `up`, la base repart vide.

### 7. À quoi sert `utf8mb4` ?

C'est l'encodage de caractères de la base. Il permet d'enregistrer correctement les **accents** (é, è, à), l'**arabe** et les caractères spéciaux (emojis compris). Sans lui, on risque d'obtenir des caractères illisibles (`Ã©` au lieu de `é`). On le définit à la création de la base :

```sql
CREATE DATABASE skillnest CHARACTER SET utf8mb4;
```

Côté client, on ajoute `--default-character-set=utf8mb4` dans la commande `mysql`.
