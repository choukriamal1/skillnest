USE skillnest;
SELECT COUNT(*) AS nbr_pub FROM courses WHERE etat='publie';

-- +---------+
-- | nbr_pub |
-- +---------+
-- |      20 |
-- +---------+

SELECT ROUND(AVG(prix),2) AS moyen_prix FROM courses WHERE prix>0;

-- +------------+
-- | moyen_prix |
-- +------------+
-- |     208.32 |
-- +------------+

SELECT MAX(prix) AS plus_haut, MIN(prix) AS plus_bas FROM courses;

-- +-----------+----------+
-- | plus_haut | plus_bas |
-- +-----------+----------+
-- |    400.00 |     0.00 |
-- +-----------+----------+

SELECT SUM(nbr_inscrit) AS total_inscrit, SUM(prix*nbr_inscrit) AS chiffres_affaires FROM courses;

-- +---------------+-----------+
-- | total_inscrit | affaire   |
-- +---------------+-----------+
-- |          2507 | 306550.00 |
-- +---------------+-----------+

SELECT niveau, COUNT(*) AS nbr_cours FROM courses GROUP BY niveau;

-- +---------------+-----------+
-- | niveau        | nbr_cours |
-- +---------------+-----------+
-- | debutant      |        11 |
-- | avance        |         5 |
-- | intermediaire |         8 |
-- +---------------+-----------+

SELECT formateur, SUM(nbr_inscrit) AS suivies FROM courses GROUP BY formateur ORDER BY suivies DESC;

-- +----------------+---------+
-- | formateur      | suivies |
-- +----------------+---------+
-- | Salma Idrissi  |     410 |
-- | Amine Berrada  |     350 |
-- | Sara Amrani    |     340 |
-- | Mehdi Rami     |     340 |
-- | Imane Tazi     |     295 |
-- | Karim Saidi    |     240 |
-- | Lina Haddad    |     150 |
-- | Ahmed Ali      |     122 |
-- | Meryem Zaki    |      95 |
-- | Nadia Fassi    |      85 |
-- | Yassine Boulah |      80 |
-- | Omar Naji      |       0 |
-- | Hiba Mansour   |       0 |
-- +----------------+---------+

SELECT formateur, COUNT(*) AS nbr_marche FROM courses WHERE etat='publie' GROUP BY formateur HAVING nbr_marche>=3;

-- +----------------+------------+
-- | formateur      | nbr_marche |
-- +----------------+------------+
-- | Sara Amrani    |          2 |
-- | Salma Idrissi  |          2 |
-- | Mehdi Rami     |          2 |
-- | Karim Saidi    |          2 |
-- | Amine Berrada  |          2 |
-- | Imane Tazi     |          2 |
-- | Yassine Boulah |          2 |
-- +----------------+------------+

