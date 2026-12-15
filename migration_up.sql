CREATE TYPE methode_de_depot AS ENUM ('depot magasin','collecte a domicile');
CREATE TYPE etat_objets AS ENUM ('bon état', 'à réparer', 'hors service');
CREATE TYPE statut_objets AS ENUM ('arrivé', 'en réparation', 'en rayon', 'vendu', 'recyclé');
CREATE TYPE reparation_resultats AS ENUM ('réussie','échouée');
CREATE TYPE mode_de_payement AS ENUM ('espèces', 'carte', 'chèque');
CREATE TYPE resultat AS ENUM ('reussie', 'echouee');


CREATE TABLE personnes (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    telephone VARCHAR(50) NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    adherant BOOLEAN DEFAULT false,
    adresse TEXT NOT NULL
);

CREATE TABLE competences (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE categories(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE vente (
    id SERIAL PRIMARY KEY,
    prix_reel NUMERIC(10,2),
    date_vente DATE NOT NULL, 
    adherant BOOLEAN DEFAULT false , 
    reglement mode_de_payement NOT NULL
);

CREATE TABLE benevoles(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL, 
    adresse TEXT NOT NULL,
    telephone VARCHAR(50) NOT NULL UNIQUE,
    date_inscription DATE NOT NULL
);

CREATE TABLE depot (
    id SERIAL PRIMARY KEY,
    recup methode_de_depot NOT NULL, 
    nombre_d_objets INTEGER,  
    date_collecte DATE NOT NULL, 
    id_personnes INTEGER NOT NULL REFERENCES personnes(id)
);

CREATE TABLE atelier (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    date_atelier DATE NOT NULL,
    duree VARCHAR(50) NOT NULL,
    nombre_de_place INTEGER NOT NULL,
    id_benevoles INTEGER NOT NULL REFERENCES benevoles(id)
);

CREATE TABLE benevole_competences (
    id_benevoles INTEGER NOT NULL REFERENCES benevoles(id),
    id_competences INTEGER NOT NULL REFERENCES competences(id),
    PRIMARY KEY (id_benevoles, id_competences)

);

CREATE TABLE objets (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
<<<<<<< HEAD
    etat etat_objets NOT NULL,
    statut statut_objets NOT NULL,
=======
    etat etat_objets NOT NULL,*
    statut etat_statut NOT NULL,*
>>>>>>> branch-rodrigo
    prix_reel NUMERIC(10,2),
    poids NUMERIC(10,2),
    id_depot INTEGER NOT NULL REFERENCES depot(id),
    id_categorie INTEGER NOT NULL REFERENCES categories(id),
    id_vente INTEGER NOT NULL REFERENCES vente(id)
);

CREATE TABLE personnes_atelier (
    id_personnes INTEGER NOT NULL REFERENCES personnes(id),
    id_atelier INTEGER NOT NULL REFERENCES atelier(id),
    presence BOOLEAN DEFAULT true,
    PRIMARY KEY (id_personnes, id_atelier)

);

CREATE TABLE reparation (
    id SERIAL PRIMARY KEY,
    date_reparation DATE NOT NULL,
    temps VARCHAR(50) NOT NULL,
    resultats resultat NOT NULL,
    id_objets INTEGER NOT NULL REFERENCES objets(id),
    id_benevoles INTEGER NOT NULL REFERENCES benevoles(id)

);
