select order_item_key, item_price, freight_value
from {{ ref('fct_order_items') }}
where item_price < 0 or freight_value < 0