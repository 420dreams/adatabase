dictionnaire de données

depot(id_depot, recup, nombre_objets,  date_collecte, nom, telephone, adherent)
objets(id_objets, id_depot, nom_objets, categorie, etat, statut,  poids)
categories(id_categorie, nom_categorie)
benevoles(nom, prenom, adresse, telephone, date_inscription, id_benevoles, competences)
competences(id_competences, nom_competences )
reparation(id_reparation, id_benevoles, id_objets, temps, resultats, date_reparation)
vente(id_vente, id_objets, prix, prix_reel, date_vente, adherent, reglement)
atelier(id_atelier, nom, date_atelier, duree, nombre_de_place, id_benevoles)
personnes(id_personnes, nom, prenom, telephone, email, adherent, adresse)