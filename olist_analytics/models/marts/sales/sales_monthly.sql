with delivered_orders as (
  select *
  from {{ ref('fct_orders') }}
  where order_status = 'delivered'
)

select
  date_trunc('month', order_date) as month,
  count(*) as total_orders,
  sum(total_order_value) as total_revenue,
  sum(total_items) as total_items_sold,
  avg(total_order_value) as avg_order_value,
  count(distinct customer_id) as unique_customers,
  avg(delivery_days) as avg_delivery_days,
  avg(case when is_delivered_on_time then 1 else 0 end) as on_time_delivery_rate
from delivered_orders
group by date_trunc('month', order_date)
