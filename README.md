# FOV SQL Portfolio

BigQuery-queries op basis van echte e-commerce en SEO-usecases van FOV.nl. Elke case demonstreert een ander SQL-concept en beantwoordt een concrete businessvraag.

## Use cases

| # | Titel | Concepten | Business context |
|---|-------|-----------|-----------------|
| [01](./01_product_performance/) | Productprestaties analyseren | JOIN, GROUP BY, ORDER BY, HAVING | Welke producten trekken veel verkeer maar genereren weinig omzet? |
| [03](./03_monthly_growth/) | Maandelijkse groei berekenen | Window function: LAG() | Hoe groeit organisch verkeer maand-over-maand? |
| [05](./05_competitor_gap/) | Concurrentiegap analyse | LEFT JOIN, NULL-check | Welke zoekwoorden heeft de concurrent, maar wij niet? |

## Context

FOV.nl is een Nederlandse e-commerce webshop. De queries zijn gebaseerd op data die dagelijks beschikbaar is via Google Search Console (GSC), Google Analytics en interne productdata. De tabellen in dit portfolio bevatten dummy-data met realistische waarden — geen echte bedrijfsdata.

Use case 05 sluit direct aan op de [Gap Intelligence Suite](https://github.com/bastiaanvdh/gap-intelligence-suite) die ik heb gebouwd om concurrentieanalyse te automatiseren.

## Dialect

Alle queries zijn geschreven in **BigQuery Standard SQL**.
