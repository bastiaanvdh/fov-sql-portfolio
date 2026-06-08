-- =============================================================
-- Dummy tabel aanmaken
-- =============================================================

CREATE OR REPLACE TABLE `fov.gsc_monthly` AS
SELECT * FROM UNNEST([
  STRUCT('2023-07' AS year_month, 18420 AS organic_sessions),
  STRUCT('2023-08',               19850),
  STRUCT('2023-09',               22100),
  STRUCT('2023-10',               26340),
  STRUCT('2023-11',               24780),
  STRUCT('2023-12',               21090),
  STRUCT('2024-01',               23450),
  STRUCT('2024-02',               25810),
  STRUCT('2024-03',               29640),
  STRUCT('2024-04',               31200),
  STRUCT('2024-05',               33890),
  STRUCT('2024-06',               36120)
]);

-- =============================================================
-- Analyse: maand-over-maand groei organisch verkeer
-- =============================================================

SELECT
  year_month,
  organic_sessions,
  LAG(organic_sessions) OVER (ORDER BY year_month)  AS prev_month_sessions,

  ROUND(
    (organic_sessions - LAG(organic_sessions) OVER (ORDER BY year_month))
    / NULLIF(LAG(organic_sessions) OVER (ORDER BY year_month), 0)
    * 100,
    1
  )                                                  AS growth_pct

FROM `fov.gsc_monthly`

ORDER BY year_month
