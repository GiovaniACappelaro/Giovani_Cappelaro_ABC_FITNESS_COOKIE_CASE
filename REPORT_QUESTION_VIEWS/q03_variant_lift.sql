SELECT
  exp664_variant_label             AS variant,
  COUNT(*)                         AS total_users,
  ROUND(
    (COUNT(*) - MIN(COUNT(*)) OVER())
    / MIN(COUNT(*)) OVER() * 100
  , 1)                             AS lift_pct
FROM
  `techtests-496919.frd_challenge.mart_user_funnel`
WHERE
  experiment_id = 664
GROUP BY
  exp664_variant_label
ORDER BY
  total_users DESC;
