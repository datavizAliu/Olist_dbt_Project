with delivered as (
  select *
  from {{ ref('fct_orders') }}
  where order_status = 'delivered'
),

customers as (
  select customer_id, customer_state, customer_city
  from {{ ref('dim_customers') }}
),

base as (
  select
    date_trunc('month', d.order_date) as month,
    c.customer_state as state,
    c.customer_city as city,
    d.delivery_days,
    d.estimated_delivery_days,
    d.is_delivered_on_time,
    d.is_delayed
  from delivered d
  left join customers c
    on d.customer_id = c.customer_id
)

select
  month,
  state,
  city,   --  for drill-down

  count(*) as total_orders,
  avg(delivery_days) as avg_delivery_days,
  avg(estimated_delivery_days) as avg_estimated_delivery_days,

  sum(case when is_delivered_on_time then 1 else 0 end) as on_time_orders,
  sum(case when is_delayed then 1 else 0 end) as delayed_orders,

  avg(case when is_delivered_on_time then 1 else 0 end) as on_time_percentage,

  -- average delay only for delayed orders
  avg(case when is_delayed then (delivery_days - estimated_delivery_days) else null end) as avg_delay_days,

  min(delivery_days) as fastest_delivery_days,
  max(delivery_days) as slowest_delivery_days

from base
group by month, state, city
