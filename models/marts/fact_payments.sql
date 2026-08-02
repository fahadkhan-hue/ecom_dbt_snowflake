{{ config(materialized='table') }}

select
    p.payment_id,
    p.order_id,
    p.customer_id,
    c.first_name,
    p.payment_date,
    p.payment_method,
    p.payment_status,
    p.payment_gateway,
    p.amount,
    p.currency
from {{ ref('stg_payments') }} p
left join {{ ref('stg_customers') }} c
    on p.customer_id = c.customer_id