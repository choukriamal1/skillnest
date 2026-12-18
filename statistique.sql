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

