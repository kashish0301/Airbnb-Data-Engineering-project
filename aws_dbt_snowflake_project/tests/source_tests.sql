{{
  config(
    severity = 'warn',
    )
}}
Select 
    1
From 
    {{ source('staging', 'bookings') }}
Where
    booking_amount <200