SELECT 
a.nom,
a.prenom,
COUNT(e.id_emprunt) AS emprunts_en_retard
FROM adherent a
JOIN emprunt e ON a.id_adherent = e.id_adherent
WHERE e.date_retour > e.date_retour_prevue
GROUP BY 
  a.id_adherent, a.nom, a.prenom
ORDER BY 
  emprunts_en_retard DESC;
