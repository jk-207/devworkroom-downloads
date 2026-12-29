-- Try in an empty SQLite session. This query only reads the values below.
-- Each team gets one thank-you for each gift it helped bring in.
WITH
agreed(gift, team) AS (
  VALUES (17,'Moss'), (17,'Fern'), (18,'Moss'), (19,'Ivy')
),
queue(gift, team) AS (
  VALUES (17,'Moss'), (17,'Fern'), (18,'Ivy'), (19,'Moss')
),
tally AS (
  SELECT gift, team, 1 AS wanted, 0 AS queued FROM agreed
  UNION ALL
  SELECT gift, team, 0, 1 FROM queue
)
SELECT gift, team, SUM(wanted) AS expected, SUM(queued) AS actual
FROM tally
GROUP BY gift, team
HAVING SUM(wanted) <> SUM(queued)
    OR SUM(wanted) > 1
    OR SUM(queued) > 1
    OR gift IS NULL OR team IS NULL
ORDER BY gift, team
