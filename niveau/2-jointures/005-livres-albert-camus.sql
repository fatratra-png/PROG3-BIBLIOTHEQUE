SELECT 
l.titre,
c.libelle AS categorie
FROM 
  livre l
JOIN ecrire e ON l.id_livre = e.id_livre
JOIN auteur a ON e.id_auteur = a.id_auteur
JOIN categorie c ON l.id_categorie = c.id_categorie
WHERE a.nom = 'Camus'
AND a.prenom = 'Albert';

