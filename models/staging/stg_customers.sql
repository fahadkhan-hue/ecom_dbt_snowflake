{{ config(materialized='view') }}

select
    customer_id,
    upper(first_name) as first_name,
    upper(last_name) as last_name,
    lower(email) as email,
    phone,
    city,
    created_date
from {{ source('raw', 'customers') }}