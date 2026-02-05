select order_id, estimated_delivery_days
from {{ ref('fct_orders') }}
where estimated_delivery_days is not null
  and estimated_delivery_days < 0
