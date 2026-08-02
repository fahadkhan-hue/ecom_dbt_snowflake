{{ config(materialized='table') }}

select
    customer_id,
    first_name,
    last_name,
    email,
    phone,
    city,
    created_date
from {{ ref('stg_customers') }}