select
    order_id,
    sum(payment_value) as payment_value,
    count(distinct payment_type) as payment_type,
    max(case when payment_type = 'voucher' then 1 else 0 end) as used_voucher_flag
from {{ ref('stg_olist__order_payments') }}
group by 1
