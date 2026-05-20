{{
  config(
    materialized = 'ephemeral'
    )
}}

With listings AS
(
    SELECT
        Listing_ID,
        property_type,
        room_type,
        city,
        country,
        listing_created_at,
        price_per_night_tag
    FROM {{ ref('obt') }}
)

Select * from listings