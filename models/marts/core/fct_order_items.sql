with items as (
    select * from {{ ref('int_order_items') }}
),

orders as (
    select
        order_id,
        purchased_at as order_date,
        customer_id
    from {{ ref('int_orders') }}
)

select
    i.order_item_key,
    i.order_id,
    i.order_item_id,
    o.customer_id,                 
    o.order_date,                 
    i.product_id,
    i.seller_id,
    i.shipping_limit_at,
    i.item_price,
    i.freight_value
from items i
left join orders o
    on i.order_id = o.order_id
