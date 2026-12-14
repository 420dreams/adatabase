CREATE TYPE methode_de_depot AS ENUM ('depot magasin','collecte a domicile');
CREATE TYPE etat_objets AS ENUM ('bon état', 'à réparer', 'hors service');
CREATE TYPE statut_objets AS ENUM ('arrivé', 'en réparation', 'en rayon', 'vendu', 'recyclé');
CREATE TYPE reparation_resultats AS ENUM ('réussie','échouée');
CREATE TYPE mode_de_payement AS ENUM ('espèces', 'carte', 'chèque');

CREATE TABLE personnes (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    telephone VARCHAR(50) NOT NULL,
    email TEXT NOT NULL,
    adherant BOOLEAN DEFAULT false , 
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
    nom VARCHAR(50) NOT NULL
    prenom VARCHAR(50) NOT NULL 
    adresse TEXT NOT NULL
    telephone VARCHAR(50) NOT NULL,
    date_inscription DATE NOT NULL, 
);

CREATE TABLE depot (
    id SERIAL PRIMARY KEY,
    recup methode_de_depot NOT NULL, 
    nombre_d_objets INTEGER,  
    date_collecte DATE NOT NULL, 
    id_personnes  INTEGER NOT NULL REFERENCES personnes(id)

CREATE TABLE atelier ();
CREATE TABLE benevole_competences ();
CREATE TABLE objets ();
CREATE TABLE personnes_atelier ();
CREATE TABLE reparation ();