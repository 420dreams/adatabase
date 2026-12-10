dictionnaire de données

depot(id_depot, methode_De_collecte, nombre_d'objets,  date_collecte, id_donateur)
objets(id_objets, id_depot, nom_objets, categorie, etat, poids)
categorie(mobilier, électroménager, livres, vaisselle, textile, jouets, bricolage)
benevoles(nom, prenom, adresse, telephone, date d'inscription, id_benevole, competences)
compétences(couture, électricité, menuiserie, informatique, vente, id_benevole)
reparation(id_reparation, id_benevole, id_objets, temps, resultats, date)
boutique(id_objets, prix, date_d'ajout)
vente(id_vente, id_objets, prix_reel, date, adhérant, mode_De_payement)
atelier(id_atelier, nom, date, duree, nombre_de_place, id_benevole, liste_d'inscrit, presence)
donateur(id_donateur, nom, prenom, telephone, email, adherant)