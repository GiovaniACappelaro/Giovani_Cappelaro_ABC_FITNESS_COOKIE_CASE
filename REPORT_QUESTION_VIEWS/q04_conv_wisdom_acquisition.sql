SELECT
  channel,
  COUNT(*)                           AS total_users,
  SUM(is_activated)                  AS activated_users,
  ROUND(AVG(is_activated) * 100, 1)  AS activation_rate_pct
FROM `techtests-496919.frd_challenge.mart_user_funnel`
GROUP BY
  channel
ORDER BY
  activation_rate_pct DESC;
