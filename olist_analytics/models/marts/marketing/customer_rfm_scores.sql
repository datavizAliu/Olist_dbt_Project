with orders as (
    select
        order_id,
        customer_id,
        order_date,
        delivered_customer_date,
        total_order_value
    from {{ ref('fct_orders') }}
    where order_status = 'delivered'
),

rfm_base as (
    select
        customer_id,

        max(delivered_customer_date) as last_order_date,
        count(order_id) as frequency,
        sum(total_order_value) as monetary_value

    from orders
    group by customer_id
),

rfm_calculated as (
    select
        customer_id,
        datediff(current_date, last_order_date) as recency_days,
        frequency,
        monetary_value
    from rfm_base
)

select * from rfm_calculated
