# Mein SQL-Projekt

Versioniertes MySQL-Datenbankprojekt mit **Flyway-Migrationen**, lokalem **Docker-Setup** und automatisierter **GitHub Actions CI-Pipeline**.

## Projektstruktur

- `migrations/` – Chronologisch versionierte Schema-Migrationen (`V001__...sql`)
- `seeds/` – Test- und Entwicklungsdaten (`dev_seed.sql`)
- `.github/workflows/` – Automatisierte CI-Pipeline (SQLFluff Linting & Migrationstests)
- `docker-compose.yml` – Lokale MySQL-8.4-Instanz inklusive automatischer Flyway-Migration

## Lokal starten

1. Datenbank & Migrationen starten:
   ```bash
   docker compose up -d
   ```

2. Optional Testdaten einspielen:
   ```bash
   docker exec -i sql-projekt-mysql mysql -uapp_user -papp_password app_db < seeds/dev_seed.sql
   ```

## Neue Migration erstellen

Neue Änderungen immer als fortlaufende Datei unter `migrations/` anlegen (z. B. `V002__add_orders_table.sql`), committen und pushen – die CI-Pipeline prüft Syntax und Ausführbarkeit automatisch.
