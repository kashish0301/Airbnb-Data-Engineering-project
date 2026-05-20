{{
  config(
    materialized = 'ephemeral',
    )
}}


With bookings AS
(
    SELECT
        BOOKING_ID,
        BOOKING_DATE,
        BOOKING_STATUS,
        CREATED_AT
    FROM {{ ref('obt') }}
)

Select * from bookings