with items as (
  select *
  from {{ ref('fct_order_items') }}
),

products as (
  select
    product_id,
    product_category_name
  from {{ ref('dim_products') }}
)

select
  date_trunc('month', i.order_date) as month,
  coalesce(p.product_category_name, 'unknown') as product_category_name,
  count(*) as items_sold,
  sum(i.item_price) as revenue,
  sum(i.freight_value) as freight
from items i
left join products p
  on i.product_id = p.product_id
group by 1, 2
