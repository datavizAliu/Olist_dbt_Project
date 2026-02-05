{# with orders as (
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

select * from rfm_calculated #}


with base_orders as (
    select
        customer_id,
        cast(order_date as date) as order_date,
        total_order_value
    from {{ ref('fct_orders') }}
    where order_date is not null
),

as_of as (
    select max(order_date) as as_of_date
    from base_orders
),

customer_agg as (
    select
        customer_id,
        max(order_date) as last_order_date,
        count(*) as frequency,
        sum(total_order_value) as monetary_value
    from base_orders
    group by customer_id
)

select
    a.customer_id,
    datediff(d.as_of_date, a.last_order_date) as recency_days,
    a.frequency,
    a.monetary_value
from customer_agg a
cross join as_of d
where d.as_of_date is not null
