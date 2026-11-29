SELECT 
c.libelle AS categorie,
COUNT(l.id_livre) AS nb_livres,
COUNT(ex.id_exemplaire) AS nb_exemplaires,
COUNT(e.id_emprunt) AS nb_total_emprunts
FROM categorie c
LEFT JOIN livre l ON c.id_categorie = l.id_categorie
LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
LEFT JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
GROUP BY c.id_categorie, c.libelle
ORDER BY nb_total_emprunts DESC;
