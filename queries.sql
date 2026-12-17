USE skillnest;
SELECT * FROM categories;

--  titre, le formateur et le prix, 
SELECT titre, formateur, prix FROM courses;

--  les cours publiés, les cours gratuits et les cours débutant en français, 
SELECT etat,prix,niveau,language_cour FROM courses WHERE etat='publie'AND prix=0 AND niveau='debutant'AND language_cour='fr';

SELECT prix, titre, language_cour FROM courses 
WHERE prix BETWEEN 100 AND 300 
AND titre LIKE "%JavaScript%" 
AND language_cour IN ('ar', 'en');

-- les cours du plus récent au plus ancien et le Top 5 des mieux notés

SELECT * FROM courses ORDER BY date_pub DESC LIMIT 5;

SELECT DISTINCT formateur FROM courses WHERE note IS NULL ; 