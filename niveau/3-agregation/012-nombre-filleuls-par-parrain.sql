SELECT 
a_parrain.nom AS nom_parrain,
a_parrain.prenom AS prenom_parrain,
COUNT(a_filleul.id_adherent) AS nb_filleuls
FROM adherent a_parrain
LEFT JOIN adherent a_filleul ON a_parrain.id_adherent = a_filleul.id_parrain
GROUP BY a_parrain.id_adherent, a_parrain.nom, a_parrain.prenom
ORDER BY
nb_filleuls DESC;
