SELECT 
e.date_emprunt,
l.titre,
e.date_retour
FROM emprunt e
JOIN exemplaire ex ON e.id_exemplaire = ex.id_exemplaire
JOIN livre l ON ex.id_livre = l.id_livre
JOIN adherent a ON e.id_adherent = a.id_adherent
WHERE a.nom = 'Rasoanaivo'
AND a.prenom = 'Lova'
ORDER BY e.date_emprunt DESC;
