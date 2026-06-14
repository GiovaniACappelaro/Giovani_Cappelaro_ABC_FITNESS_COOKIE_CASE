SELECT
  signup_month,
  channel,
  COUNT(*) AS signups
FROM 
    `techtests-496919.frd_challenge.mart_user_funnel`
WHERE 
    signup_year = 2020 AND signup_month_num IN (9, 10, 11, 12) --latest 4 months to highlight November
GROUP BY
  signup_month,
  channel
ORDER BY
  signup_month,
  channel;