with source as (
    select *
    from {{ ref('stg_olist__customers') }}
)

select
    customer_zip_code as zip_code_prefix,
    any_value(customer_city)  as city,
    any_value(customer_state) as state
from source
group by zip_code_prefix







{# {{ config(materialized='view') }}

with customer_geo as (
    select
        trim(customer_zip_code) as zip_code_prefix,
        upper(trim(customer_city)) as city,
        upper(trim(customer_state)) as state
    from {{ ref('stg_olist__customers') }}
    where customer_zip_code is not null
),

seller_geo as (
    select
        trim(seller_zip_code) as zip_code_prefix,
        upper(trim(seller_city)) as city,
        upper(trim(seller_state)) as state
    from {{ ref('stg_olist__sellers') }}
    where seller_zip_code is not null
),

combined as (
    select * from customer_geo
    union all
    select * from seller_geo
),

deduped as (
    select
        zip_code_prefix,
        city,
        state,
        row_number() over (
            partition by zip_code_prefix, city, state
            order by zip_code_prefix
        ) as rn
    from combined
)

select
    {{ dbt_utils.generate_surrogate_key([
        'zip_code_prefix',
        'city',
        'state'
    ]) }} as geography_key,
    zip_code_prefix,
    city,
    state
from deduped
where rn = 1 #}





{# -- TESTING -- #}





{# {{ config(materialized='view') }}

with customer_geo as (
    select distinct
        customer_zip_code as zip_code_prefix,
        customer_city as city,
        customer_state as state
    from {{ ref('stg_olist__customers') }}
),

seller_geo as (
    select distinct
        seller_zip_code_prefix as zip_code_prefix,
        seller_city as city,
        seller_state as state
    from {{ ref('stg_olist__sellers') }}
),

combined as (
    select * from customer_geo
    union
    select * from seller_geo
)

select
    zip_code_prefix,
    city,
    state
from combined
where zip_code_prefix is not null #}
