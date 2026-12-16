-- Question 1 : Combien d'objets avons-nous reçus le mois dernier, et quel poids total ?

SELECT
    COUNT(*) AS nombre_objets,
    COALESCE(SUM(objets.poids), 0) AS poids_total
FROM objets
JOIN depot ON depot.id = objets.id_depot
WHERE depot.date_collecte >= DATE_TRUNC('month', CURRENT_DATE) - INTERVAL '1 month'
  AND depot.date_collecte < DATE_TRUNC('month', CURRENT_DATE);

-- Question 2 : Quels objets sont actuellement en rayon, et depuis combien de temps ?

SELECT 
    nom,
    date_mise_en_rayon 
FROM objets 
WHERE statut = 'en rayon';

-- Question 3 : Quelle catégorie se vend le mieux ? Laquelle rapporte le plus ?

SELECT
    categories.nom AS categorie,
    COUNT(*) AS nombre_ventes,
    SUM(objets.prix) AS total_rapporte
FROM objets
JOIN categories ON categories.id = objets.id_categorie
WHERE objets.statut = 'vendu'
GROUP BY categories.id, categories.nom
ORDER BY nombre_ventes DESC, total_rapporte DESC;

-- Question 4 : Combien d'heures de bénévolat ont été consacrées à la réparation cette année ?

SELECT
    COALESCE(SUM(temps::numeric), 0) AS total_heures
FROM reparation
WHERE date_reparation >= DATE_TRUNC('year', CURRENT_DATE)
AND date_reparation < DATE_TRUNC('year', CURRENT_DATE) + INTERVAL '1 year';

-- Question 5 : Quel est le taux de réussite des réparations, par bénévole et globalement ?

-- Par bénévole

SELECT
    benevoles.nom,
    benevoles.prenom,
    COUNT(*) AS nombre_reparations,
    COUNT(*) FILTER (WHERE reparation.resultats = 'réussie') AS reparations_reussies,
    ROUND(100.0 * COUNT(*) FILTER (WHERE reparation.resultats = 'réussie') / COUNT(*), 1) AS taux_reussite
FROM reparation
JOIN benevoles ON benevoles.id = reparation.id_benevoles
GROUP BY benevoles.id, benevoles.nom, benevoles.prenom
ORDER BY taux_reussite DESC, nombre_reparations DESC;

-- Globalement

SELECT
    COUNT(*) AS nombre_reparations,
    COUNT(*) FILTER (WHERE resultats = 'réussie') AS reparations_reussies,
    ROUND(100.0 * COUNT(*) FILTER (WHERE resultats = 'réussie') / NULLIF(COUNT(*), 0), 1) AS taux_reussite
FROM reparation;
 
--  Quelles personnes nous ont fait plus de trois dépôts ?
SELECT  personnes.id, personnes.nom, personnes.prenom, COUNT(depot.id) AS nombre_de_depots
FROM personnes
JOIN depot ON personnes.id = depot.id_personnes
GROUP BY personnes.id, personnes.nom, personnes.prenom
HAVING COUNT(depot.id) > 3;

-- Quel poids total avons-nous détourné de la déchetterie (tout ce qui n'est pas recyclé) ?
SELECT SUM(poids) AS poids_non_recycle
FROM objets
WHERE statut <> 'recyclé';

-- Quel est le taux de présence réelle sur nos ateliers ?
SELECT ROUND(100.0 * COUNT(*) FILTER (WHERE presence = true)/ NULLIF(COUNT(*), 0),2) AS taux_presence
FROM personnes_atelier;


-- Quels bénévoles ont la compétence « électricité » ?
SELECT benevoles.nom, benevoles.prenom
FROM benevoles
JOIN benevole_competences ON benevoles.id = benevole_competences.id_benevoles
JOIN competences ON benevole_competences.id_competences = competences.id
WHERE competences.nom = 'électricité';

-- Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?
SELECT nom, date_mise_en_rayon
FROM objets
WHERE statut = 'en rayon'
AND date_mise_en_rayon < CURRENT_DATE - INTERVAL '6 months';