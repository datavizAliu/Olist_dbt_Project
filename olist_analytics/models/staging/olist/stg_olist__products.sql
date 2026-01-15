select
    product_id,
    coalesce(product_category_name, 'unknown') as product_category_name,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
from {{ source('olist', 'olist_products_dataset') }}
