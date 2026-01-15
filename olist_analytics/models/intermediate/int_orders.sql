with orders as (
    select * from {{ ref('stg_olist__orders') }}
)

select
    order_id,
    customer_id,
    order_status,

    cast(order_purchase_ts as timestamp) as purchased_at,
    cast(order_approved_ts as timestamp) as approved_at,
    cast(order_delivered_carrier_ts as timestamp) as shipped_at,
    cast(order_delivered_customer_ts as timestamp) as delivered_at,
    cast(order_estimated_delivery_date as timestamp) as estimated_delivery_at

from orders
