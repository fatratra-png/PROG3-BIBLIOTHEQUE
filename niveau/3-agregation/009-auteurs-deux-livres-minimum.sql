SELECT
    a.nom,
    a.prenom,
    COUNT(l.id_livre) AS nb_livres
FROM auteur a
JOIN ecrire e ON a.id_auteur = e.id_auteur
JOIN livre l ON e.id_livre = l.id_livre
GROUP BY a.id_auteur, a.nom, a.prenom
HAVING 
  COUNT(l.id_livre)>=2
ORDER BY nb_livres DESC;
