dictionnaire de données

depot(id_depot, methode_De_collecte, nombre_d'objets,  date_collecte, nom, telephone, adherante)
objets(id_objets, id_depot, nom_objets, categorie, etat, statut,  poids)
categorie(id_categorie, nom_categorie)
benevoles(nom, prenom, adresse, telephone, date d'inscription, id_benevole, competences)
competences(id_competences, nom_competences )
reparation(id_reparation, id_benevole, id_objets, temps, resultats, date)
vente(id_vente, id_objets, prix, prix_reel, date, adhérant, mode_De_payement)
atelier(id_atelier, nom, date, duree, nombre_de_place, id_benevole)
personnes(id_personnes, nom, prenom, telephone, email, adherant, adresse)




On aura 2 entiter distincte pour les 4, une pour les benevoles qui participes au activiter de l'association et une entiter pour les personnes qui relier les 3 autres a savoir s'inscrire au activiter, faire des donnation, ou acheter dans le magasin.