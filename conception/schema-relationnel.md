
Schéma relationnel (R1, R2, R3)

<u>souligné</u> = clé primaire, # = clé étrangère

- Personnes(<u>id_personnes</u>, nom, prenom, telephone, email, adherant, adresse)
- Depot(<u>id_depot</u>, methode_de_collecte, nombre_d_objets, date_collecte, #id_personnes)
- Categorie(<u>id_categorie</u>, nom_categorie)
- Vente(<u>id_vente</u>, prix, prix_reel, date, adherant, mode_de_paiement)
- Objets(<u>id_objets</u>, nom_objets, etat, statut, poids, #id_depot, #id_categorie, #id_vente)
- Benevoles(<u>id_benevole</u>, nom, prenom, adresse, telephone, date_inscription)
- Competences(<u>id_competences</u>, nom_competences)
- Reparation(<u>id_reparation</u>, date, temps, resultats, #id_objets #id_benevole)
- Atelier(<u>id_atelier</u>, nom, date, duree, nombre_de_place, #id_benevole)
- benevole_competences(<u>#id_benevole, #id_competences</u>)
- personnes_atelier(<u>#id_personnes, #id_atelier</u>, presence)


enum 
 methode de depot
 etat objets
 statut objets
 reparation resultats
 mode de payement
 