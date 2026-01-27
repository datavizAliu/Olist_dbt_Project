with orders as (
  select *
  from {{ ref('fct_orders') }}
  where order_status = 'delivered'
),

customers as (
  select
    customer_id,
    customer_state
  from {{ ref('dim_customers') }}
)

select
  date_trunc('month', o.order_date) as month,
  c.customer_state as state,
  count(*) as total_orders,
  sum(o.total_order_value) as total_revenue,
  avg(o.total_order_value) as avg_order_value,
  avg(o.delivery_days) as avg_delivery_days,
  avg(case when o.is_delivered_on_time then 1 else 0 end) as on_time_delivery_rate
from orders o
left join customers c
  on o.customer_id = c.customer_id
group by 1, 2
