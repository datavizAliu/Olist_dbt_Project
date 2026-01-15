select
    review_id,
    order_id,
    review_score,
    cast(review_creation_date as timestamp) as review_created_ts,
    cast(review_answer_timestamp as timestamp) as review_answered_ts
from {{ source('olist', 'olist_order_reviews_dataset') }}
