with orders as (
  select *
  from {{ ref('fct_orders') }}
  where order_status = 'delivered'
),

items as (
  select *
  from {{ ref('fct_order_items') }}
),

orders_month as (
  select
    date_trunc('month', order_date) as month,
    count(*) as total_orders,
    sum(total_order_value) as total_revenue,
    sum(total_freight_value) as total_freight,
    avg(delivery_days) as avg_delivery_days,
    {{ bool_rate('is_delivered_on_time') }} as on_time_rate
  from orders
  group by 1
),

items_month as (
  select
    date_trunc('month', order_date) as month,
    count(*) as total_items,
    sum(item_price) as item_revenue,
    sum(freight_value) as item_freight
  from items
  group by 1
)

select
  o.month,
  o.total_orders,
  coalesce(i.total_items, 0) as total_items,

  o.total_revenue,
  o.total_freight,

  -- ratios
  {{ safe_divide('o.total_freight', 'o.total_revenue') }} as freight_pct_of_revenue,
  {{ safe_divide('o.total_freight', 'o.total_orders') }} as avg_freight_per_order,

  o.avg_delivery_days,
  o.on_time_rate

from orders_month o
left join items_month i
  on o.month = i.month
