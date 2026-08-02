{{ config(materialized='table') }}

select
    product_id,
    product_name,
    category_id,
    price
from {{ ref('stg_products') }}