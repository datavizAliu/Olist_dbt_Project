select payment_key, payment_value
from {{ ref('fct_payments') }}
where payment_value < 0