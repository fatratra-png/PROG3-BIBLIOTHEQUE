SELECT
    a_parrain.nom AS nom_parrain,
    a_parrain.prenom AS prenom_parrain,
    COUNT(a_filleul.id_adherent) AS nombre_de_filleuls
FROM
    ADHERENT a_parrain
LEFT JOIN
    ADHERENT a_filleul ON a_parrain.id_adherent = a_filleul.id_parrain
GROUP BY
    a_parrain.id_adherent, a_parrain.nom, a_parrain.prenom
ORDER BY
    nombre_de_filleuls DESC;
