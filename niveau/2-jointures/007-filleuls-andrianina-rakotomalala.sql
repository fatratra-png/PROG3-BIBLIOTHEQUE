SELECT 
a.nom,
a.prenom
FROM adherent a
WHERE a.id_parrain = (
  SELECT id_adherent
  FROM adherent
  WHERE nom = 'Rakotomalala'
  AND prenom = 'Andrianina'
)
  ;
