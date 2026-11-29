SELECT 
a.nom,
a.prenom,
COUNT(e.id_emprunt) AS nb_emprunts_en_cours
FROM adherent a
JOIN emprunt e ON a.id_adherent = e.id_adherent
WHERE e.date_retour IS NULL
GROUP BY 
a.id_adherent, a.nom, a.prenom
HAVING COUNT(e.id_emprunt)>1
ORDER BY nb_emprunts_en_cours DESC;
