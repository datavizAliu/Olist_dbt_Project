with orders as (
    select * from {{ ref('int_orders') }}
),

payments as (
    select * from {{ ref('int_order_payments') }}
),

items as (
    select
        order_id,
        sum(item_price) as order_item_amount,
        sum(freight_amount) as freight_amount
    from {{ ref('int_order_items') }}
    group by 1
),

reviews as (
    select * from {{ ref('int_order_reviews') }}
)

select
    o.order_id,
    o.customer_id,
    o.order_status,

    o.purchased_at,
    o.delivered_at,

    coalesce(i.order_item_amount, 0) as order_item_amount,
    coalesce(i.freight_amount, 0) as freight_amount,
    coalesce(p.total_payment_amount, 0) as total_payment_amount,
    r.review_score

from orders o
left join payments p on o.order_id = p.order_id
left join items i on o.order_id = i.order_id
left join reviews r on o.order_id = r.order_id
