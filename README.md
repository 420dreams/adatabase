docker compose exec -T db psql -U ada -d laremise < migration_up.sql
docker compose exec -T db psql -U ada -d laremise < seed.sql
docker compose exec -T db psql -U ada -d laremise < queries.sql
