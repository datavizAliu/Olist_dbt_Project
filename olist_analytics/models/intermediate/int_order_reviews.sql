with reviews as (
    select *
    from {{ ref('stg_olist__order_reviews') }}
    where order_id is not null
)

select
    order_id,
    case
        when review_score in ('1','2','3','4','5') then cast(review_score as integer)
        else null
    end as review_score,
    cast(review_created_ts as timestamp) as review_created_at
from reviews