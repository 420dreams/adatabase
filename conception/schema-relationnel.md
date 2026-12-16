
Schéma relationnel (R1, R2, R3)

<u>souligné</u> = clé primaire, # = clé étrangère

 - 0 Personnes(<u>id_personnes</u>, nom, prenom, telephone, email, adherent, adresse)
- 0 Competences(<u>id_competences</u>, nom_competences)
- 0 Categories(<u>id_categorie</u>, nom_categorie)
- 0 Vente(<u>id_vente</u>, prix_reel, date_vente, adherent, reglement)
- 0 Benevoles(<u>id_benevoles</u>, nom, prenom, adresse, telephone, date_inscription)
 - 1 Depot(<u>id_depot</u>, recup, nombre_objets, date_collecte, #id_personnes)
- 1 benevole_competences(<u>#id_benevoles, #id_competences</u>)
- 1 Atelier(<u>id_atelier</u>, nom, date_atelier, duree, nombre_de_place, #id_benevoles)
- 2 Objets(<u>id_objets</u>, nom, etat, statut, prix, poids, date_mise_en_rayon, #id_depot, #id_categorie, #id_vente)
- 2 personnes_atelier(<u>#id_personnes, #id_atelier</u>, presence)
-  3 Reparation(<u>id_reparation</u>, date_reparation, temps, resultats, #id_objets, #id_benevoles)


enum 
 méthode de dépôt
 état objets
 statut objets
 résultats réparation
 mode de paiement
 