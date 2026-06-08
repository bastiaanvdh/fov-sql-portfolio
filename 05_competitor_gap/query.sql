-- =============================================================
-- Dummy tabellen aanmaken
-- =============================================================

CREATE OR REPLACE TABLE `fov.own_keywords` AS
SELECT * FROM UNNEST([
  STRUCT('verfpistool kopen'            AS keyword, 420  AS clicks, 5800  AS impressions),
  STRUCT('blanke lak hoogglans'         ,            88  ,          3200),
  STRUCT('schuurpapier p80'             ,           312  ,          6100),
  STRUCT('maskeertape schilders'        ,           198  ,          4400),
  STRUCT('verfroller set'               ,           145  ,          3900),
  STRUCT('primer hechting spuiten'      ,            62  ,          2800),
  STRUCT('verfkwast haar'               ,            29  ,          1600),
  STRUCT('lakverf buiten hout'          ,            11  ,           890)
]);

CREATE OR REPLACE TABLE `fov.competitor_keywords` AS
SELECT * FROM UNNEST([
  STRUCT('verfpistool kopen'            AS keyword, 'Competitor-A' AS source),
  STRUCT('blanke lak hoogglans'         ,           'Competitor-A'),
  STRUCT('verf afplakfolie rol'         ,           'Competitor-A'),  -- gap
  STRUCT('epoxy vloerverf grijs'        ,           'Competitor-A'),  -- gap
  STRUCT('grondverf roest'              ,           'Competitor-A'),  -- gap
  STRUCT('schuurpapier p80'             ,           'Competitor-B'),
  STRUCT('betonverf buiten'             ,           'Competitor-B'),  -- gap
  STRUCT('houtbescherming transparant'  ,           'Competitor-B'),  -- gap
  STRUCT('maskeertape schilders'        ,           'Competitor-B'),
  STRUCT('verfroller set'               ,           'Competitor-B')
]);

-- =============================================================
-- Analyse: zoekwoorden die concurrent heeft maar wij niet
-- =============================================================

SELECT
  c.keyword,
  c.source                                          AS competitor,
  -- eigen data is NULL omdat het keyword ontbreekt in own_keywords
  o.clicks                                          AS own_clicks,
  o.impressions                                     AS own_impressions

FROM `fov.competitor_keywords`  AS c
LEFT JOIN `fov.own_keywords`    AS o USING (keyword)

WHERE o.keyword IS NULL          -- gap: concurrent heeft het, wij niet

ORDER BY c.source, c.keyword
