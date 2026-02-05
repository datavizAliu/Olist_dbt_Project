with items as (
  select *
  from {{ ref('fct_order_items') }}
),

sellers as (
  select seller_id, seller_state, seller_city
  from {{ ref('dim_sellers') }}
)

select
  date_trunc('month', i.order_date) as month,
  i.seller_id,
  s.seller_state as state,
  s.seller_city as city,

  count(*) as items_sold,
  count(distinct i.order_id) as orders_count,
  sum(i.item_price) as revenue,
  sum(i.freight_value) as freight,
  avg(i.item_price) as avg_item_price,
  avg(i.freight_value) as avg_freight_per_item

from items i
left join sellers s
  on i.seller_id = s.seller_id
group by 1,2,3,4
