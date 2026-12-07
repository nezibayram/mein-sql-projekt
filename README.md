# E-Commerce SQL Data Warehouse & Schema Project

[![MySQL CI](https://github.com/nezibayram/mein-sql-projekt/blob/main/.github/workflows/sql-ci.yml)](https://github.com/nezibayram/mein-sql-projekt/blob/main/.github/workflows/sql-ci.yml)

Versioniertes MySQL-Datenbankprojekt mit **Flyway-Migrationen**, analytischen **Reporting-Views**, automatisierten **SQL-Assertions** und einer vollständigen **GitHub Actions CI/CD-Pipeline**.

## Architektur & Features

- **Normalisiertes Schema (`migrations/`):** Saubere 3NF-Modellierung mit Primär-/Fremdschlüsseln, `CHECK`-Constraints und Performance-Indizes.
- **Analytische Views (`repeatable/views/`):** Umsatz-Ranking pro Kunde (`v_customer_revenue` mit CTEs und Window Functions) sowie Kategorie-Performance (`v_category_performance`).
- **Automatisierte Qualitätssicherung (`.github/workflows/`):** Jeder Push durchläuft SQL-Linting (**SQLFluff**), Datenbankmigration (**Flyway**), Seed-Import und automatisierte SQL-Assertions (`tests/`).
- **Reproduzierbare Entwicklungsumgebung (`docker-compose.yml`):** Lokale MySQL-8.4-Datenbank inklusive automatischer Migration mit einem Befehl.

## Datenmodell (ER-Diagramm)

```mermaid
erDiagram
    USERS ||--o{ ORDERS : places
    CATEGORIES ||--o{ PRODUCTS : contains
    ORDERS ||--|{ ORDER_ITEMS : includes
    PRODUCTS ||--o{ ORDER_ITEMS : ordered_in

    USERS {
        int id PK
        varchar username UK
        varchar email UK
        timestamp created_at
    }
    CATEGORIES {
        int id PK
        varchar name UK
        text description
    }
    PRODUCTS {
        int id PK
        int category_id FK
        varchar sku UK
        varchar name
        decimal price
        int stock_quantity
    }
    ORDERS {
        int id PK
        int user_id FK
        enum status
        timestamp ordered_at
    }
    ORDER_ITEMS {
        int id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price
    }
```

## Lokal starten

1. Datenbank & Migrationen starten:
   ```bash
   docker compose up -d
   ```

2. Testdaten & SQL-Tests ausführen:
   ```bash
   docker exec -i sql-projekt-mysql mysql -uapp_user -papp_password app_db < seeds/dev_seed.sql
   docker exec -i sql-projekt-mysql mysql -uapp_user -papp_password app_db < tests/test_schema.sql
   ```
