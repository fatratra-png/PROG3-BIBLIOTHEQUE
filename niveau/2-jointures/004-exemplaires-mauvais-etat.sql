SELECT 
e.code_barre,
l.titre,
c.libelle
FROM exemplaire e
JOIN livre l ON e.id_livre = l.id_livre
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE e.etat = 'mauvais'
ORDER BY e.code_barre;
