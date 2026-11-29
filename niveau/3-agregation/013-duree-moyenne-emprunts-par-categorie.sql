SELECT
    c.libelle AS categorie,
    ROUND(AVG(e.date_retour - e.date_emprunt), 1) AS duree_moyenne_emprunt_jours
FROM
    emprunt e
JOIN
    exemplaire ex ON e.id_exemplaire = ex.id_exemplaire
JOIN
    livre l ON ex.id_livre = l.id_livre
JOIN
    categorie c ON l.id_categorie = c.id_categorie
WHERE
    e.date_retour IS NOT NULL
GROUP BY
    c.id_categorie, c.libelle
ORDER BY
    duree_moyenne_emprunt_jours DESC;