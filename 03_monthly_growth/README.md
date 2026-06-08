# Use Case 03 — Maandelijkse groei organisch verkeer

## Business vraag

Hoe groeit het organische verkeer van FOV.nl maand-over-maand? Dips of pieken helpen SEO-inspanningen te koppelen aan resultaten — en seizoenspatronen te onderscheiden van echte groei.

## Aanpak

Met de `LAG()` window function halen we per rij de waarde van de vorige maand op, zonder een self-join nodig te hebben. Vervolgens berekenen we het groeipercentage als `(huidig - vorig) / vorig * 100`.

## Tabel

**`fov.gsc_monthly`**

| year_month | organic_sessions |
|------------|-----------------|
| 2023-07 | 18420 |
| 2023-08 | 19850 |
| 2023-09 | 22100 |
| ... | ... |

## Verwachte output

| year_month | organic_sessions | prev_month_sessions | growth_pct |
|------------|-----------------|---------------------|------------|
| 2023-07 | 18420 | NULL | NULL |
| 2023-08 | 19850 | 18420 | 7.8 |
| 2023-09 | 22100 | 19850 | 11.3 |
| 2023-10 | 26340 | 22100 | 19.2 |
| 2023-11 | 24780 | 26340 | -5.9 |
| 2023-12 | 21090 | 24780 | -14.9 |
| 2024-01 | 23450 | 21090 | 11.2 |
| ... | | | |

De eerste rij heeft `NULL` voor `prev_month_sessions` en `growth_pct` — er is geen vorige maand beschikbaar. Dit is het verwachte gedrag van `LAG()` aan het begin van de reeks.

November en december tonen negatieve groei: een seizoenspatroon typisch voor B2B-gerichte producten (minder bouwactiviteit in de winter).

## SQL-concepten

- `LAG(kolom) OVER (ORDER BY ...)` — window function die de vorige rij ophaalt
- `NULLIF` — bescherming tegen deling door nul (eerste rij)
- `ROUND(..., 1)` — één decimaal voor leesbaarheid
- Geen `GROUP BY` nodig — window functions werken op rijniveau
