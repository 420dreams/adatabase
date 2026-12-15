-- seed.sql : données de démonstration de La Remise
-- À lancer après migration_up.sql.
-- Les dates des dépôts, réparations, ventes et ateliers sont relatives à aujourd'hui
-- (CURRENT_DATE - 30 = il y a 30 jours) : « le mois dernier » ou « plus de six mois »
-- donnent donc toujours des résultats.

BEGIN;

-- On vide les tables et on remet les id à 1 pour pouvoir relancer le fichier
TRUNCATE reparation, personnes_atelier, objets, benevole_competences, atelier,
         depot, benevoles, vente, categories, competences, personnes
RESTART IDENTITY;

-- 12 personnes (donatrices, acheteuses ou inscrites aux ateliers)
INSERT INTO personnes (nom, prenom, telephone, email, adherant, adresse) VALUES
('Lefebvre',  'Martine',  '06 39 98 10 01', 'martine.lefebvre@example.com', true,  '12 rue des Lilas'),       -- 1
('Benali',    'Karim',    '06 39 98 10 02', 'karim.benali@example.com',     true,  '4 avenue Jean Jaurès'),   -- 2
('Moreau',    'Sophie',   '06 39 98 10 03', 'sophie.moreau@example.com',    false, '27 rue Victor Hugo'),     -- 3
('Da Silva',  'Paulo',    '06 39 98 10 04', 'paulo.dasilva@example.com',    true,  '8 impasse du Moulin'),    -- 4
('Girard',    'Élodie',   '06 39 98 10 05', 'elodie.girard@example.com',    false, '31 boulevard Voltaire'),  -- 5
('Nguyen',    'Minh',     '06 39 98 10 06', 'minh.nguyen@example.com',      false, '15 rue de la Gare'),      -- 6
('Petit',     'Gérard',   '06 39 98 10 07', 'gerard.petit@example.com',     true,  '2 place de la Mairie'),   -- 7
('Traoré',    'Aminata',  '06 39 98 10 08', 'aminata.traore@example.com',   false, '19 rue Pasteur'),         -- 8
('Rousseau',  'Claire',   '06 39 98 10 09', 'claire.rousseau@example.com',  true,  '44 rue des Écoles'),      -- 9
('Fontaine',  'Lucas',    '06 39 98 10 10', 'lucas.fontaine@example.com',   false, '6 chemin des Vignes'),    -- 10
('Haddad',    'Nadia',    '06 39 98 10 11', 'nadia.haddad@example.com',     true,  '23 rue du Marché'),       -- 11
('Schmitt',   'Bernard',  '06 39 98 10 12', 'bernard.schmitt@example.com',  false, '10 allée des Tilleuls');  -- 12

-- 7 compétences
INSERT INTO competences (nom) VALUES
('couture'),       -- 1
('électricité'),   -- 2
('menuiserie'),    -- 3
('informatique'),  -- 4
('vente'),         -- 5
('mécanique vélo'),-- 6
('peinture');      -- 7

-- 8 catégories
INSERT INTO categories (nom) VALUES
('mobilier'),         -- 1
('électroménager'),   -- 2
('livres'),           -- 3
('vaisselle'),        -- 4
('textile'),          -- 5
('jouets'),           -- 6
('bricolage'),        -- 7
('sport et loisirs'); -- 8

-- 12 ventes : prix_reel = total payé au passage en caisse (remise pour les adhérents)
INSERT INTO vente (prix_reel, date_vente, adherant, reglement) VALUES
( 85.00, CURRENT_DATE - 300, true,  'carte'),    -- 1
( 75.00, CURRENT_DATE - 270, true,  'chèque'),   -- 2
(130.00, CURRENT_DATE - 235, false, 'carte'),    -- 3
( 55.00, CURRENT_DATE - 205, true,  'espèces'),  -- 4
(120.00, CURRENT_DATE - 180, false, 'carte'),    -- 5
( 35.00, CURRENT_DATE - 148, true,  'espèces'),  -- 6
( 30.00, CURRENT_DATE - 120, false, 'espèces'),  -- 7
( 65.00, CURRENT_DATE - 85,  true,  'chèque'),   -- 8
( 58.00, CURRENT_DATE - 60,  false, 'carte'),    -- 9
( 45.00, CURRENT_DATE - 35,  true,  'carte'),    -- 10
(  9.00, CURRENT_DATE - 15,  false, 'espèces'),  -- 11
( 15.00, CURRENT_DATE - 5,   true,  'carte');    -- 12

-- 12 bénévoles
INSERT INTO benevoles (nom, prenom, adresse, telephone, date_inscription) VALUES
('Marchand',  'Yves',     '3 rue du Lavoir',         '06 39 98 20 01', '2018-03-12'),  -- 1
('Bernard',   'Odile',    '18 rue Molière',          '06 39 98 20 02', '2018-09-01'),  -- 2
('Cohen',     'David',    '7 quai de la Rivière',    '06 39 98 20 03', '2019-01-20'),  -- 3
('Lambert',   'Julie',    '52 rue de la République', '06 39 98 20 04', '2019-11-05'),  -- 4
('Diallo',    'Mamadou',  '9 rue des Acacias',       '06 39 98 20 05', '2020-06-15'),  -- 5
('Robin',     'Thérèse',  '21 avenue Foch',          '06 39 98 20 06', '2021-02-08'),  -- 6
('Garcia',    'Miguel',   '14 rue du Four',          '06 39 98 20 07', '2021-10-18'),  -- 7
('Perrin',    'Anaïs',    '5 rue Émile Zola',        '06 39 98 20 08', '2022-04-25'),  -- 8
('Kowalski',  'Adam',     '33 rue des Jardins',      '06 39 98 20 09', '2023-01-09'),  -- 9
('Morel',     'Françoise','1 place de l''Église',    '06 39 98 20 10', '2023-09-14'),  -- 10
('Aubert',    'Hugo',     '28 rue Jules Ferry',      '06 39 98 20 11', '2024-05-02'),  -- 11
('Mansouri',  'Leïla',    '16 boulevard Gambetta',   '06 39 98 20 12', '2025-01-30');  -- 12

-- 21 dépôts : Martine (1) en a fait 5, Paulo (4) en a fait 4, Karim (2) en a fait 3
INSERT INTO depot (recup, nombre_d_objets, date_collecte, id_personnes) VALUES
('collecte a domicile', 3, CURRENT_DATE - 330, 1),   -- 1
('depot magasin',       2, CURRENT_DATE - 318, 2),   -- 2
('depot magasin',       2, CURRENT_DATE - 300, 3),   -- 3
('collecte a domicile', 3, CURRENT_DATE - 285, 4),   -- 4
('depot magasin',       2, CURRENT_DATE - 262, 1),   -- 5
('depot magasin',       2, CURRENT_DATE - 245, 5),   -- 6
('collecte a domicile', 2, CURRENT_DATE - 230, 6),   -- 7
('depot magasin',       2, CURRENT_DATE - 210, 4),   -- 8
('depot magasin',       2, CURRENT_DATE - 190, 7),   -- 9
('depot magasin',       2, CURRENT_DATE - 170, 2),   -- 10
('depot magasin',       2, CURRENT_DATE - 150, 1),   -- 11
('collecte a domicile', 3, CURRENT_DATE - 130, 8),   -- 12
('depot magasin',       2, CURRENT_DATE - 110, 4),   -- 13
('depot magasin',       2, CURRENT_DATE - 90,  9),   -- 14
('depot magasin',       2, CURRENT_DATE - 72,  1),   -- 15
('collecte a domicile', 2, CURRENT_DATE - 50,  10),  -- 16
('depot magasin',       2, CURRENT_DATE - 40,  4),   -- 17
('depot magasin',       2, CURRENT_DATE - 30,  2),   -- 18
('depot magasin',       2, CURRENT_DATE - 20,  11),  -- 19
('collecte a domicile', 3, CURRENT_DATE - 10,  1),   -- 20
('depot magasin',       2, CURRENT_DATE - 3,   12);  -- 21

-- 5 ateliers (durée en heures). « Répare ton vélo » est proposé deux fois, le dernier est à venir
INSERT INTO atelier (nom, date_atelier, duree, nombre_de_place, id_benevoles) VALUES
('Répare ton vélo',                CURRENT_DATE - 200, '3',   8,  7),  -- 1
('Initiation couture',             CURRENT_DATE - 140, '2.5', 6,  2),  -- 2
('Réparer son petit électroménager', CURRENT_DATE - 75, '3',  8,  3),  -- 3
('Répare ton vélo',                CURRENT_DATE - 25,  '3',   8,  7),  -- 4
('Restaurer un meuble en bois',    CURRENT_DATE + 20,  '4',   6,  1);  -- 5

-- Compétences des bénévoles (Françoise, n° 10, n'en a aucune)
INSERT INTO benevole_competences (id_benevoles, id_competences) VALUES
(1, 3), (1, 7),
(2, 1),
(3, 2), (3, 4),
(4, 5),
(5, 2), (5, 3),
(6, 1), (6, 5),
(7, 6), (7, 2),
(8, 4),
(9, 3), (9, 6),
(11, 2), (11, 4), (11, 5),
(12, 1), (12, 7);

-- 46 objets
-- date_mise_en_rayon est NULL si l'objet n'est jamais passé en rayon
-- id_vente est NULL si l'objet n'est pas vendu
INSERT INTO objets (nom, etat, statut, prix, poids, date_mise_en_rayon, id_depot, id_categorie, id_vente) VALUES
('Armoire en pin',              'bon état',     'vendu',          80.00, 62.00, CURRENT_DATE - 325, 1,  1, 1),     -- 1
('Commode trois tiroirs',       'à réparer',    'vendu',          45.00, 34.00, CURRENT_DATE - 310, 1,  1, 2),     -- 2
('Lave-linge',                  'hors service', 'recyclé',        NULL,  68.00, NULL,               1,  2, NULL),  -- 3
('Carton de romans policiers',  'bon état',     'vendu',          12.00,  8.50, CURRENT_DATE - 316, 2,  3, 1),     -- 4
('Service à thé en porcelaine', 'bon état',     'vendu',          18.00,  3.20, CURRENT_DATE - 315, 2,  4, 2),     -- 5
('Manteau en laine',            'bon état',     'vendu',          20.00,  1.80, CURRENT_DATE - 298, 3,  5, 2),     -- 6
('Grille-pain',                 'à réparer',    'recyclé',        NULL,   1.60, NULL,               3,  2, NULL),  -- 7
('Table de salle à manger',     'bon état',     'vendu',          90.00, 41.00, CURRENT_DATE - 280, 4,  1, 3),     -- 8
('Lot de quatre chaises',       'à réparer',    'vendu',          40.00, 18.00, CURRENT_DATE - 265, 4,  1, 3),     -- 9
('Buffet en chêne',             'bon état',     'en rayon',      120.00, 75.00, CURRENT_DATE - 278, 4,  1, NULL),  -- 10
('Perceuse filaire',            'à réparer',    'vendu',          25.00,  2.40, CURRENT_DATE - 248, 5,  7, 4),     -- 11
('Puzzle 1000 pièces',          'bon état',     'recyclé',         4.00,  0.90, CURRENT_DATE - 260, 5,  6, NULL),  -- 12 (invendu, sorti après six mois)
('Vélo enfant',                 'à réparer',    'vendu',          35.00,  9.50, CURRENT_DATE - 225, 6,  8, 4),     -- 13
('Encyclopédie en 12 volumes',  'bon état',     'en rayon',       30.00, 22.00, CURRENT_DATE - 242, 6,  3, NULL),  -- 14
('Réfrigérateur',               'hors service', 'recyclé',        NULL,  55.00, NULL,               7,  2, NULL),  -- 15
('Canapé deux places',          'bon état',     'vendu',         110.00, 48.00, CURRENT_DATE - 226, 7,  1, 5),     -- 16
('Mixeur plongeant',            'bon état',     'vendu',          10.00,  1.10, CURRENT_DATE - 208, 8,  2, 5),     -- 17
('Machine à coudre',            'à réparer',    'en rayon',       60.00,  9.80, CURRENT_DATE - 195, 8,  2, NULL),  -- 18
('Lot de bandes dessinées',     'bon état',     'vendu',          15.00,  5.40, CURRENT_DATE - 188, 9,  3, 6),     -- 19
('Douze assiettes creuses',     'bon état',     'vendu',          14.00,  6.30, CURRENT_DATE - 187, 9,  4, 6),     -- 20
('Boîte à outils',              'bon état',     'vendu',          22.00,  7.60, CURRENT_DATE - 168, 10, 7, 7),     -- 21
('Lampe de chevet',             'à réparer',    'vendu',          12.00,  1.30, CURRENT_DATE - 155, 10, 1, 6),     -- 22
('Robe d''été',                 'bon état',     'vendu',           8.00,  0.40, CURRENT_DATE - 148, 11, 5, 7),     -- 23
('Circuit de train en bois',    'bon état',     'vendu',          16.00,  2.70, CURRENT_DATE - 147, 11, 6, 8),     -- 24
('Bibliothèque en bois',        'bon état',     'vendu',          55.00, 38.00, CURRENT_DATE - 126, 12, 1, 8),     -- 25
('Cuisinière à gaz',            'hors service', 'recyclé',        NULL,  47.00, NULL,               12, 2, NULL),  -- 26
('Fauteuil à bascule',          'à réparer',    'en rayon',       50.00, 14.50, CURRENT_DATE - 108, 12, 1, NULL),  -- 27
('Aspirateur traîneau',         'à réparer',    'vendu',          30.00,  5.90, CURRENT_DATE - 92,  13, 2, 9),     -- 28
('Cocotte en fonte',            'bon état',     'vendu',          28.00,  5.10, CURRENT_DATE - 108, 13, 4, 9),     -- 29
('Raquettes de tennis',         'bon état',     'en rayon',       15.00,  0.80, CURRENT_DATE - 88,  14, 8, NULL),  -- 30
('Veste en jean',               'bon état',     'vendu',          12.00,  0.90, CURRENT_DATE - 87,  14, 5, 10),    -- 31
('Cafetière électrique',        'à réparer',    'recyclé',        NULL,   1.90, NULL,               15, 2, NULL),  -- 32
('Ponceuse électrique',         'à réparer',    'en rayon',       20.00,  2.20, CURRENT_DATE - 55,  15, 7, NULL),  -- 33
('Bureau d''écolier',           'bon état',     'vendu',          40.00, 23.00, CURRENT_DATE - 47,  16, 1, 10),    -- 34
('Four à micro-ondes',          'à réparer',    'en rayon',       35.00, 12.40, CURRENT_DATE - 28,  16, 2, NULL),  -- 35
('Lot de romans jeunesse',      'bon état',     'vendu',           9.00,  4.20, CURRENT_DATE - 38,  17, 3, 11),    -- 36
('Poupée ancienne',             'à réparer',    'vendu',          18.00,  0.70, CURRENT_DATE - 24,  17, 6, 12),    -- 37
('Saladier en verre',           'bon état',     'en rayon',        6.00,  1.20, CURRENT_DATE - 28,  18, 4, NULL),  -- 38
('Robot de cuisine',            'à réparer',    'en réparation',  NULL,   4.30, NULL,               18, 2, NULL),  -- 39
('Rideaux en lin',              'bon état',     'en rayon',       14.00,  1.50, CURRENT_DATE - 18,  19, 5, NULL),  -- 40
('Trottinette',                 'à réparer',    'en réparation',  NULL,   4.60, NULL,               19, 8, NULL),  -- 41
('Table basse',                 'bon état',     'en rayon',       25.00, 13.00, CURRENT_DATE - 7,   20, 1, NULL),  -- 42
('Congélateur',                 'hors service', 'arrivé',         NULL,  39.00, NULL,               20, 2, NULL),  -- 43
('Vélo de ville',               'à réparer',    'en réparation',  NULL,  15.20, NULL,               20, 8, NULL),  -- 44
('Jeu de société',              'bon état',     'arrivé',         NULL,   1.10, NULL,               21, 6, NULL),  -- 45
('Fer à repasser',              'à réparer',    'arrivé',         NULL,   1.40, NULL,               21, 2, NULL);  -- 46

-- Inscriptions aux ateliers (présence NULL = l'atelier n'a pas encore eu lieu)
INSERT INTO personnes_atelier (id_personnes, id_atelier, presence) VALUES
(2,  1, true),  (5,  1, true),  (6,  1, false), (10, 1, true),  (12, 1, false),
(1,  2, true),  (3,  2, true),  (8,  2, false), (9,  2, true),  (11, 2, true),
(1,  3, true),  (4,  3, false), (6,  3, true),  (7,  3, true),
(3,  4, true),  (5,  4, false), (6,  4, true),  (8,  4, true),  (10, 4, false), (11, 4, true),
(1,  5, NULL),  (4,  5, NULL),  (7,  5, NULL),  (9,  5, NULL);

-- 16 réparations (temps en heures, toujours un nombre pour pouvoir faire temps::numeric)
INSERT INTO reparation (date_reparation, temps, resultats, id_objets, id_benevoles) VALUES
(CURRENT_DATE - 318, '4',    'reussie', 2,  1),
(CURRENT_DATE - 290, '1.5',  'echouee', 7,  3),
(CURRENT_DATE - 272, '6',    'reussie', 9,  5),
(CURRENT_DATE - 252, '2',    'reussie', 11, 3),
(CURRENT_DATE - 238, '1',    'echouee', 13, 9),   -- vélo enfant : premier essai
(CURRENT_DATE - 230, '3.5',  'reussie', 13, 7),   -- vélo enfant : second essai
(CURRENT_DATE - 200, '5',    'reussie', 18, 11),
(CURRENT_DATE - 160, '1',    'reussie', 22, 5),
(CURRENT_DATE - 115, '7.5',  'reussie', 27, 1),
(CURRENT_DATE - 100, '2.5',  'reussie', 28, 3),
(CURRENT_DATE - 65,  '1.5',  'echouee', 32, 11),  -- cafetière : premier essai
(CURRENT_DATE - 58,  '2',    'echouee', 32, 5),   -- cafetière : second essai, puis recyclage
(CURRENT_DATE - 61,  '2',    'reussie', 33, 7),
(CURRENT_DATE - 36,  '3',    'reussie', 35, 3),
(CURRENT_DATE - 29,  '1.5',  'reussie', 37, 12),
(CURRENT_DATE - 12,  '2',    'echouee', 39, 11);  -- robot de cuisine : toujours en réparation

COMMIT;
