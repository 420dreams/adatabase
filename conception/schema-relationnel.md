
Schéma relationnel (R1, R2, R3)

<u>souligné</u> = clé primaire, # = clé étrangère

 - 0 Personnes(<u>id_personnes</u>, nom, prenom, telephone, email, adherant, adresse)
- 0 Competences(<u>id_competences</u>, nom_competences)
- 0 Categorie(<u>id_categorie</u>, nom_categorie)
- 0 Vente(<u>id_vente</u>, prix_reel, date, adherant, mode_de_paiement)
- 0 Benevoles(<u>id_benevole</u>, nom, prenom, adresse, telephone, date_inscription)
 - 1 Depot(<u>id_depot</u>, methode_de_collecte, nombre_d_objets, date_collecte, #id_personnes)
- 1 benevole_competences(<u>#id_benevole, #id_competences</u>)
- 1 Atelier(<u>id_atelier</u>, nom, date, duree, nombre_de_place, #id_benevole)
- 2 Objets(<u>id_objets</u>, nom, etat, statut, prix, poids, date_mise_en_rayon, #id_depot, #id_categorie, #id_vente)
- 2 personnes_atelier(<u>#id_personnes, #id_atelier</u>, presence)
-  3 Reparation(<u>id_reparation</u>, date, temps, resultats, #id_objets, #id_benevole)


enum 
 methode de depot
 etat objets
 statut objets
 reparation resultats
 mode de payement
 