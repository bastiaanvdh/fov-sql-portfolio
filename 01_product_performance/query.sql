-- =============================================================
-- Dummy tabellen aanmaken
-- =============================================================

CREATE OR REPLACE TABLE `fov.traffic` AS
SELECT * FROM UNNEST([
  STRUCT(DATE '2024-03-01' AS date, '/verfpistolen/wagner-w950'     AS page_url, 'PROD-001' AS product_id, 1840 AS sessions),
  STRUCT(DATE '2024-03-01',         '/lakken/blanke-lak-hoogglans'  ,            'PROD-002',               3120),
  STRUCT(DATE '2024-03-01',         '/borstels/verfroller-9cm'      ,            'PROD-003',                980),
  STRUCT(DATE '2024-03-01',         '/schuurpapier/p80-vel'         ,            'PROD-004',               2450),
  STRUCT(DATE '2024-03-01',         '/maskeertape/3m-pro'           ,            'PROD-005',                410),
  STRUCT(DATE '2024-03-01',         '/verfbakjes/set-5-stuks'       ,            'PROD-006',                620),
  STRUCT(DATE '2024-03-01',         '/primers/hechting-spray'       ,            'PROD-007',               1100),
  STRUCT(DATE '2024-03-01',         '/verfkwasten/premium-set'      ,            'PROD-008',                890),
  STRUCT(DATE '2024-03-01',         '/afplakfolie/groot'            ,            'PROD-009',                330),
  STRUCT(DATE '2024-03-01',         '/reiniger/verfoplosser-500ml'  ,            'PROD-010',                270)
]);

CREATE OR REPLACE TABLE `fov.revenue` AS
SELECT * FROM UNNEST([
  STRUCT('PROD-001' AS product_id,  42 AS orders,  3318.00 AS revenue_eur),
  STRUCT('PROD-002',                 8,              472.00),
  STRUCT('PROD-003',                61,              854.00),
  STRUCT('PROD-004',               312,             2184.00),
  STRUCT('PROD-005',               198,             1386.00),
  STRUCT('PROD-006',               145,              870.00),
  STRUCT('PROD-007',                23,              874.00),
  STRUCT('PROD-008',                19,              646.00),
  STRUCT('PROD-009',                 5,               99.50),
  STRUCT('PROD-010',                 4,               55.60)
]);

-- =============================================================
-- Analyse: hoog verkeer, lage omzet
-- =============================================================

SELECT
  t.product_id,
  t.page_url,
  SUM(t.sessions)                                          AS total_sessions,
  SUM(r.orders)                                            AS total_orders,
  ROUND(SUM(r.revenue_eur), 2)                             AS total_revenue_eur,
  ROUND(SUM(r.revenue_eur) / NULLIF(SUM(t.sessions), 0), 4) AS revenue_per_session

FROM `fov.traffic`  AS t
JOIN `fov.revenue`  AS r USING (product_id)

GROUP BY
  t.product_id,
  t.page_url

HAVING
  SUM(t.sessions) > 100

ORDER BY
  total_sessions   DESC,
  revenue_per_session ASC
