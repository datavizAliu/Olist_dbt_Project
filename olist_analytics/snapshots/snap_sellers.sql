{% snapshot snap_sellers %}
{{
  config(
    target_schema='snapshots',
    unique_key='seller_id',
    strategy='check',
    check_cols=['seller_city','seller_state','seller_zip_code_prefix']
  )
}}

select
  seller_id,
  seller_city,
  seller_state,
  seller_zip_code_prefix
from {{ ref('dim_sellers') }}

{% endsnapshot %}
