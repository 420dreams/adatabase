# Adatabase

Base de données PostgreSQL pour **La Remise**, une association qui récupère, répare et revend des objets. Elle permet de suivre les dépôts, les objets, les réparations, les ventes, les bénévoles et les ateliers.

## Lancer le projet

Démarrer la base de données :

```bash
docker compose up -d
```

Créer les tables :

```bash
docker compose exec -T db psql -U ada -d laremise < migration_up.sql
```

Ajouter les données :

```bash
docker compose exec -T db psql -U ada -d laremise < seed.sql
```

Lancer les requêtes d'analyse :

```bash
docker compose exec -T db psql -U ada -d laremise < queries.sql
```

## Repartir de zéro

Supprimer les tables, puis relancer les commandes à partir de la création des tables :

```bash
docker compose exec -T db psql -U ada -d laremise < migration_down.sql
```

Arrêter la base de données :

```bash
docker compose down
```

## Contenu du projet

- `conception/` : notre démarche et notre méthodologie (dictionnaire de données, schémas, décisions)
- `migration_up.sql` : création des tables
- `migration_down.sql` : suppression des tables
- `seed.sql` : données de démonstration
- `queries.sql` : requêtes qui répondent aux questions de l'association
