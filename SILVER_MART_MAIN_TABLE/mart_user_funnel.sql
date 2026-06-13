CREATE OR REPLACE TABLE `techtests-496919.frd_challenge.mart_user_funnel` AS

--activations by user (considering both events and 7 day time window)
WITH activation_events AS (
  SELECT
    CAST(a.user_id AS INT64) AS user_id,
    -- MUST GRAB THE USERS PERFORMING ACTIONS
  FROM `techtests-496919.frd_challenge.raw_activity` a
  INNER JOIN
  `techtests-496919.frd_challenge.raw_members` m
  ON CAST(a.user_id AS INT64) = CAST(m.user_id AS INT64)
  WHERE DATE_DIFF( --NEED THE DATES TO DIFF
    date_expr, 
    date_expr, 
    date_part
  ) BETWEEN 0 AND 7
  GROUP BY
    CAST(a.user_id AS INT64)
)