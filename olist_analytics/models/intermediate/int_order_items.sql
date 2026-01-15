with items as (
    select * from {{ ref('stg_olist__order_items') }}
)

select
    order_item_key,
    order_id,
    order_item_id,
    product_id,
    seller_id,

    shipping_limit_ts as shipping_limit_at,
    price as item_price,
    freight_value as freight_amount

from items
