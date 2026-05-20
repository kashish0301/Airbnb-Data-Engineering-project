{{ config(
    materialized='incremental',
) }}

SELECT * FROM {{ source('staging', 'listings') }}

{%  if is_incremental() %}
    where created_at > (Select max(coalesce(created_at, '1900-01-01')) from {{ this }})
{% endif %}