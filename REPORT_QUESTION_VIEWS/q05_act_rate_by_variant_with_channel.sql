--Lift = ((Rate B - Rate A) / Rate A) * 100 

SELECT
  exp664_variant_label               AS variant,
  channel,
  COUNT(*)                           AS total_users,
  SUM(is_activated)                  AS activated_users,
  ROUND(AVG(is_activated) * 100, 1)  AS activation_rate_pct
FROM
  `techtests-496919.frd_challenge.mart_user_funnel`
WHERE
  experiment_id = 664
GROUP BY
  exp664_variant_label,
  channel
ORDER BY
  channel,
  exp664_variant_label;
