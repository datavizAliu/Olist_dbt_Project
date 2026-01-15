select
    order_id,
    sum(payment_value) as total_payment_amount,
    count(distinct payment_type) as payment_method_count,
    max(case when payment_type = 'voucher' then 1 else 0 end) as used_voucher_flag
from {{ ref('stg_olist__order_payments') }}
group by 1
