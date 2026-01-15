with dates as (
    select distinct purchased_at as date_day
    from {{ ref('fct_orders') }}
)

select
    date_day,
    extract(year from date_day) as year,
    extract(month from date_day) as month,
    extract(day from date_day) as day,
    extract(week from date_day) as week,
    extract(quarter from date_day) as quarter
from dates
