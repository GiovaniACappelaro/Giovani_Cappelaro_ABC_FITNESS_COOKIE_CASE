WITH variant_metrics AS (
  SELECT
    exp664_variant_label                  AS variant,
    COUNT(*)                              AS total_users,
    SUM(is_activated)                     AS activated_users,
    ROUND(AVG(is_activated) * 100, 1)     AS activation_rate_pct
  FROM 
    `techtests-496919.frd_challenge.mart_user_funnel`
  WHERE 
    experiment_id = 664
  GROUP BY
    exp664_variant_label
),

baseline AS (
  -- AVG Signups excluding november 2020
  SELECT 
    ROUND(AVG(monthly_signups), 0) AS avg_monthly_signups
  FROM (
    SELECT 
      signup_month, COUNT(*) AS monthly_signups
    FROM 
      `techtests-496919.frd_challenge.mart_user_funnel`
    WHERE 
      signup_month != '2020-11'
    GROUP BY 
      signup_month
  )
)

SELECT
  v.variant,
  v.total_users,
  v.activation_rate_pct,
  b.avg_monthly_signups                                          AS baseline_monthly_signups,
  ROUND(b.avg_monthly_signups * (1 + (
    SELECT (MAX(total_users) - MIN(total_users)) / MIN(total_users)
    FROM variant_metrics
  )), 0)                                                         AS projected_signups_with_v1,
  ROUND(b.avg_monthly_signups * (v.activation_rate_pct / 100))  AS projected_activated
FROM variant_metrics v
CROSS JOIN baseline b
ORDER BY v.variant;