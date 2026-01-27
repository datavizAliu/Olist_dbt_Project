with orders as (
    select
        customer_id,
        order_date,
        total_order_value
    from {{ ref('fct_orders') }}
    where order_status = 'delivered'
),

aggregated as (
    select
        customer_id,

        min(order_date) as first_order_date,
        max(order_date) as last_order_date,

        count(*) as total_orders,
        sum(total_order_value) as lifetime_value,
        avg(total_order_value) as avg_order_value

    from orders
    group by customer_id
)

select
    customer_id,
    first_order_date,
    last_order_date,
    total_orders,
    lifetime_value,
    avg_order_value,
    datediff(last_order_date, first_order_date) as customer_lifetime_days
from aggregated
