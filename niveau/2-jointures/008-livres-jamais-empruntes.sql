SELECT 
l.titre
FROM livre l
LEFT JOIN exemplaire ex ON l.id_livre = ex.id_livre
LEFT JOIN emprunt e ON ex.id_exemplaire = e.id_exemplaire
WHERE e.id_exemplaire IS NULL;
