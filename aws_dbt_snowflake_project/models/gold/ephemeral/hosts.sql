{{
  config(
    materialized = 'ephemeral',
    )
}}


With hosts AS
(
    SELECT
        Host_ID,
        Host_Name,
        IS_Superhost,
        response_rate_quality,
        Host_created_at
    FROM {{ ref('obt') }}
)

Select * from hosts