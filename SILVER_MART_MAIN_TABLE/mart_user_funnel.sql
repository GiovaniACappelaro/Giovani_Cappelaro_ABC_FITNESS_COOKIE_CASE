CREATE OR REPLACE TABLE `techtests-496919.frd_challenge.mart_user_funnel` AS

--activations by user (considering both events and 7 day time window)
WITH activation_events AS (
  SELECT
    CAST(a.user_id AS INT64) AS user_id,
    --treatment for spaces and case sensitive issues that could come from the sources
    MAX(CASE WHEN LOWER(TRIM(a.act_type)) = 'add_flavour' THEN 1 ELSE 0 END) AS did_add_flavour,
    MAX(CASE WHEN LOWER(TRIM(a.act_type)) = 'select_category' THEN 1 ELSE 0 END) AS did_select_category
  FROM `techtests-496919.frd_challenge.raw_activity` a
  INNER JOIN
  `techtests-496919.frd_challenge.raw_members` m
  ON CAST(a.user_id AS INT64) = CAST(m.user_id AS INT64)
  WHERE 
  --Bringing Data only from users on the 7 day activation
  DATE_DIFF(
    PARSE_DATE('%Y-%m-%d' , a.act_timestamp ), 
    PARSE_DATE('%Y-%m-%d' ,m.signup_date), 
    DAY
  ) BETWEEN 0 AND 7
  GROUP BY
    CAST(a.user_id AS INT64)

),