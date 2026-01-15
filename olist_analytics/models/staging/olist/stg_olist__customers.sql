select
    customer_id,
    customer_unique_id,
    trim(cast(customer_zip_code_prefix as string)) as customer_zip_code,
    customer_city,
    customer_state
from {{ source('olist', 'olist_customers_dataset') }}
