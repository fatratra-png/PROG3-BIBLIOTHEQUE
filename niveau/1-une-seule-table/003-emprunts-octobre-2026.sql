SELECT * FROM emprunt
WHERE
EXTRACT(MONTH FROM date_emprunt)=10
AND EXTRACT(YEAR FROM date_emprunt)=2026
ORDER BY date_emprunt ASC;
