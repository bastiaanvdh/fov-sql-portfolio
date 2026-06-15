# Use Case 05 — Concurrentiegap analyse

## Business vraag

Welke zoekwoorden ranken concurrenten op, maar FOV.nl niet? Dit zijn directe kansen: onderwerpen waar gebruikers naar zoeken én waarvoor al bewijs is dat ze converteren bij een concurrent.

## Aanpak

Via een `LEFT JOIN` combineren we de zoekwoordenlijst van de concurrent met onze eigen GSC-data. Rijen waar onze eigen data `NULL` is, zijn gaps — keywords die de concurrent dekt maar wij niet. Sortering op zoekvolume of bron helpt prioriteren.

Dit is de SQL-variant van de [Gap Intelligence Suite](https://github.com/bastiaanvdh/gap-intelligence-suite), een Python-tool die ik heb gebouwd om dit proces te automatiseren voor FOV.nl. De tool crawlt concurrenten, trekt GSC-data op en genereert content briefs. De query hieronder geeft inzicht in de kern van die logica.

## Tabellen

**`fov.own_keywords`** — eigen zoekwoorden uit Google Search Console

| keyword | clicks | impressions |
|---------|--------|-------------|
| verfpistool kopen | 420 | 5800 |
| blanke lak hoogglans | 88 | 3200 |
| ... | ... | ... |

**`fov.competitor_keywords`** — zoekwoorden geïdentificeerd bij concurrenten

| keyword | source |
|---------|--------|
| verfpistool kopen | Competitor-A |
| verf afplakfolie rol | Competitor-A |
| ... | ... |

## Verwachte output

| keyword | competitor | own_clicks | own_impressions |
|---------|------------|------------|-----------------|
| epoxy vloerverf grijs | Competitor-A | NULL | NULL |
| grondverf roest | Competitor-A | NULL | NULL |
| verf afplakfolie rol | Competitor-A | NULL | NULL |
| betonverf buiten | Competitor-B | NULL | NULL |
| houtbescherming transparant | Competitor-B | NULL | NULL |

Vijf gaps gevonden. `epoxy vloerverf grijs` en `grondverf roest` zijn producten die FOV.nl verkoopt maar nog niet op rankt — directe actie: landingspagina versterken.

## SQL-concepten

- `LEFT JOIN` — alle rijen uit de linker tabel bewaren, ook zonder match
- `WHERE o.keyword IS NULL` — filter op ontbrekende match = de gap
- Commentaar in de dummy data markeert welke rijen gaps zijn voor leesbaarheid
