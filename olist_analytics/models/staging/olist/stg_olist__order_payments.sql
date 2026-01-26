select
  order_id,
  cast(payment_sequential as int) as payment_sequential,
  cast(payment_type as string) as payment_type,
  cast(payment_installments as int) as payment_installments,
  cast(payment_value as double) as payment_value
from {{ source('olist', 'olist_order_payments_dataset') }}

