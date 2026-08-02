{{ config(materialized='view') }}

select
    payment_id,
    order_id,
    customer_id,
    payment_date,
    payment_method,
    payment_status,
    transaction_id,
    payment_gateway,
    amount,
    currency
from {{ source('raw', 'payments') }}