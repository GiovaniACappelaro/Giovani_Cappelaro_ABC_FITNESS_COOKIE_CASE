SELECT
  channel,
  COUNT(*) AS signups
FROM `techtests-496919.frd_challenge.mart_user_funnel`
GROUP BY
  channel