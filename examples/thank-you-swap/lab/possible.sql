-- All assignments of four distinct gift/team pairs with these totals.
-- Each of the nine candidates gets a number so a < b < c < d visits
-- each four-cell selection exactly once. No permanent tables are needed.
WITH
gifts(gift) AS (VALUES (17),(18),(19)),
teams(team) AS (VALUES ('Moss'),('Fern'),('Ivy')),
cells AS (
  SELECT ROW_NUMBER() OVER (ORDER BY gift, team) AS n, gift, team
  FROM gifts CROSS JOIN teams
),
fours AS (
  SELECT a.n AS ia, b.n AS ib, c.n AS ic, d.n AS id
  FROM cells a
  JOIN cells b ON b.n > a.n
  JOIN cells c ON c.n > b.n
  JOIN cells d ON d.n > c.n
)
SELECT
  MAX(CASE WHEN gift = 17 AND team = 'Moss' THEN 'X' ELSE '.' END) AS moss17,
  MAX(CASE WHEN gift = 17 AND team = 'Fern' THEN 'X' ELSE '.' END) AS fern17,
  MAX(CASE WHEN gift = 17 AND team = 'Ivy'  THEN 'X' ELSE '.' END) AS ivy17,
  MAX(CASE WHEN gift = 18 THEN team END) AS team18,
  MAX(CASE WHEN gift = 19 THEN team END) AS team19
FROM fours JOIN cells ON n IN (ia,ib,ic,id)
GROUP BY ia,ib,ic,id
HAVING SUM(CASE WHEN gift = 17 THEN 1 ELSE 0 END) = 2
   AND SUM(CASE WHEN gift = 18 THEN 1 ELSE 0 END) = 1
   AND SUM(CASE WHEN gift = 19 THEN 1 ELSE 0 END) = 1
   AND SUM(CASE WHEN team = 'Moss' THEN 1 ELSE 0 END) = 2
   AND SUM(CASE WHEN team = 'Fern' THEN 1 ELSE 0 END) = 1
   AND SUM(CASE WHEN team = 'Ivy'  THEN 1 ELSE 0 END) = 1
ORDER BY moss17 DESC, fern17 DESC, team18, team19
