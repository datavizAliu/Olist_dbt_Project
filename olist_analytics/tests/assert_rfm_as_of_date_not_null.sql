with as_of as (
  select max(cast(order_date as date)) as as_of_date
  from {{ ref('fct_orders') }}
)

select *
from as_of
where as_of_date is null