select *
from {{ source('olist', 'olist_orders_dataset') }}