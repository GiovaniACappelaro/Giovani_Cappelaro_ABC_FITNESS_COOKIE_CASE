SELECT
  signup_month,
  channel,
  COUNT(*) AS signups
FROM 
    `techtests-496919.frd_challenge.mart_user_funnel`
GROUP BY
  signup_month,
  channel
ORDER BY
  signup_month,
  channel;