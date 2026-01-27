select
  customer_id,
  first_order_date,
  last_order_date
from {{ ref('customer_ltv') }}
where first_order_date > last_order_date
