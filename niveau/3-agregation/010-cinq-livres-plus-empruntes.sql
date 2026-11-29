SELECT
l.titre,
COUNT(e.id_emprunt) AS nb_emprunts
FROM livre l
JOIN exemplaire ex ON l.id_livre = ex.id_livre
JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
GROUP BY 
l.id_livre, l.titre
ORDER BY nb_emprunts DESC
LIMIT 5;
