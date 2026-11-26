WITH cte as(
  SELECT
    *,
    SUM(num_users) OVER(ORDER BY searches) as cumsum_users,
    SUM(num_users) OVER() as tot_users
  FROM search_frequency
)

SELECT
  ROUND(AVG(searches), 1) as median
FROM cte
WHERE tot_users <= cumsum_users * 2 AND
  tot_users >= (cumsum_users - num_users) * 2