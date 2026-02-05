{% snapshot snap_customers %}
{{
  config(
    target_schema='snapshots',
    unique_key='customer_id',
    strategy='check',
    check_cols=['customer_city','customer_state','customer_zip_code']
  )
}}

select
  customer_id,
  customer_city,
  customer_state,
  customer_zip_code
from {{ ref('dim_customers') }}

{% endsnapshot %}