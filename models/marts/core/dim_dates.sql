with bounds as (
    select
        min(order_date) as min_date,
        max(order_date) as max_date
    from {{ ref('fct_orders') }}
),

dates as (
    select
        explode(sequence(min_date, max_date, interval 1 day)) as date_day
    from bounds
)

select
    date_day,
    year(date_day) as year,
    month(date_day) as month,
    day(date_day) as day,
    weekofyear(date_day) as week,
    quarter(date_day) as quarter,
    date_trunc('month', date_day) as month_start
from dates

