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

--Show users filling the activation criteria 
activation_flags AS (
    SELECT
        user_id,
        did_add_flavour,
        did_select_category,
        CASE
            WHEN (did_add_flavour = 1 AND did_select_category = 1) THEN 1
            ELSE 0
            END
        AS is_activated
    FROM 
        activation_events
)

--FINAL JOIN FOR MULTIPLE USAGE
SELECT
    CAST(m.user_id AS INT64)                                     AS user_id,
    PARSE_DATE('%Y-%m-%d', m.signup_date)                        AS signup_date,
    --Date format breakdown - Not required for a Dashboard deliver, just for this analysis / answers 
    FORMAT_DATE('%Y-%m', PARSE_DATE('%Y-%m-%d', m.signup_date))  AS signup_month,
    EXTRACT(YEAR  FROM PARSE_DATE('%Y-%m-%d', m.signup_date))    AS signup_year,
    EXTRACT(MONTH FROM PARSE_DATE('%Y-%m-%d', m.signup_date))    AS signup_month_num,
    --
    TRIM(UPPER(m.channel))                                       AS channel,
    CAST(e.experiment_id AS INT64)                               AS experiment_id,
    CAST(e.variant_id    AS INT64)                               AS variant_id,
    --Relevant experiment 664 exclusive label
    CASE
        WHEN CAST(e.experiment_id AS INT64) = 664
        THEN CONCAT('Variant ', e.variant_id)
        ELSE NULL
    END                                                          AS exp664_variant_label,

    COALESCE(af.did_add_flavour,     0)                          AS did_add_flavour,
    COALESCE(af.did_select_category, 0)                          AS did_select_category,
    COALESCE(af.is_activated,        0)                          AS is_activated

FROM
    `techtests-496919.frd_challenge.raw_members` m --main source for user grain level
LEFT JOIN
    activation_flags af
    ON CAST(m.user_id AS INT64) = CAST(af.user_id AS INT64)
LEFT JOIN
    `techtests-496919.frd_challenge.raw_experiment` e
    ON CAST(m.user_id AS INT64) = CAST(e.user_id AS INT64);
