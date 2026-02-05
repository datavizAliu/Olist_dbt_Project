with orders as (
    select
        customer_id,
        date_trunc('month', order_date) as order_month
    from {{ ref('fct_orders') }}
    where order_status = 'delivered'
),

first_order as (
    select
        customer_id,
        min(order_month) as cohort_month
    from orders
    group by customer_id
),

cohort_activity as (
    select
        o.customer_id,
        f.cohort_month,
        o.order_month,
        datediff(o.order_month, f.cohort_month) / 30 as cohort_index
    from orders o
    join first_order f
        on o.customer_id = f.customer_id
)

select
    cohort_month,
    cohort_index,
    count(distinct customer_id) as active_customers
from cohort_activity
group by cohort_month, cohort_index
