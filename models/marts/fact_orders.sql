{{ config(materialized='table') }}

select
    o.order_id,
    o.customer_id,
    c.first_name,
    c.last_name,
    c.city,
    o.order_date,
    o.status,
    o.total_amount
from {{ ref('stg_orders') }} o
left join {{ ref('stg_customers') }} c
    on o.customer_id = c.customer_id