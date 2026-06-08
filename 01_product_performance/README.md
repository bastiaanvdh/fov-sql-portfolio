# Use Case 01 — Productprestaties analyseren

## Business vraag

Welke producten trekken veel organisch verkeer maar genereren weinig omzet? Dit zijn kandidaten voor conversieoptimialisatie: betere productomschrijving, scherpere prijs, of een landingspagina-audit.

## Aanpak

Twee tabellen worden samengevoegd: `traffic` (sessies per productpagina) en `revenue` (orders en omzet per product). Per product berekenen we `revenue_per_session` als efficiëntiemaatstaf. Producten met meer dan 100 sessies worden gesorteerd op meeste traffic én laagste omzet-per-sessie bovenaan.

## Tabellen

**`fov.traffic`**

| date | page_url | product_id | sessions |
|------|----------|------------|----------|
| 2024-03-01 | /verfpistolen/wagner-w950 | PROD-001 | 1840 |
| 2024-03-01 | /lakken/blanke-lak-hoogglans | PROD-002 | 3120 |
| ... | ... | ... | ... |

**`fov.revenue`**

| product_id | orders | revenue_eur |
|------------|--------|-------------|
| PROD-001 | 42 | 3318.00 |
| PROD-002 | 8 | 472.00 |
| ... | ... | ... |

## Verwachte output

| product_id | page_url | total_sessions | total_orders | total_revenue_eur | revenue_per_session |
|------------|----------|---------------|-------------|-------------------|---------------------|
| PROD-002 | /lakken/blanke-lak-hoogglans | 3120 | 8 | 472.00 | 0.1513 |
| PROD-001 | /verfpistolen/wagner-w950 | 1840 | 42 | 3318.00 | 1.8033 |
| PROD-004 | /schuurpapier/p80-vel | 2450 | 312 | 2184.00 | 0.8914 |
| ... | | | | | |

`PROD-002` (blanke lak) springt eruit: 3120 sessies maar slechts 8 orders en €472 omzet. Dit is een duidelijke conversieproblemstuk — goede SEO-positie, maar de pagina converteert niet.

## SQL-concepten

- `JOIN ... USING` — tabellen combineren op gedeelde sleutel
- `GROUP BY` — aggregatie per product
- `HAVING` — filter ná aggregatie (niet `WHERE`)
- `NULLIF` — bescherming tegen deling door nul
- `ORDER BY` op meerdere kolommen — traffic ↓, efficiëntie ↑
