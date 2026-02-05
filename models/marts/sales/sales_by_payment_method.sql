with payments as (
  select * from {{ ref('fct_payments') }}
),

orders as (
  select
    order_id,
    order_date
  from {{ ref('fct_orders') }}
  where order_status = 'delivered'
)

select
  date_trunc('month', o.order_date) as month,
  p.payment_type,
  count(distinct p.order_id) as orders_count,
  sum(p.payment_value) as payment_revenue,
  avg(p.payment_value) as avg_payment_value,
  avg(p.payment_installments) as avg_installments
from payments p
join orders o
  on p.order_id = o.order_id
group by 1, 2
