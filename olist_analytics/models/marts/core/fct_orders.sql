with orders as (
    select * from {{ ref('int_orders') }}
),

items_agg as (
    select
        order_id,
        count(*) as total_items,
        sum(item_price) as total_order_value,
        sum(freight_value) as total_freight_value
    from {{ ref('int_order_items') }}
    group by order_id
),

payments_agg as (
    select
        order_id,
        sum(payment_value) as payment_value
    from {{ ref('stg_olist__order_payments') }}
    group by order_id
),

reviews_agg as (
    select
        order_id,
        avg(review_score) as review_score
    from {{ ref('int_order_reviews') }}
    group by order_id
)

select
    o.order_id,
    o.customer_id,
    o.order_status,


    o.purchased_at as order_date,
    o.approved_at as approved_date,
    o.shipped_at as delivered_carrier_date,
    o.delivered_at as delivered_customer_date,
    o.estimated_delivery_at as estimated_delivery_date,

    coalesce(i.total_items, 0) as total_items,
    coalesce(i.total_order_value, 0) as total_order_value,
    coalesce(i.total_freight_value, 0) as total_freight_value,

    coalesce(p.payment_value, 0) as payment_value,
    r.review_score,

    {# case
        when o.delivered_at is not null
         and o.estimated_delivery_at is not null
         and o.delivered_at <= o.estimated_delivery_at
        then true else false
    end as is_delivered_on_time,

    case
        when o.delivered_at is not null
         and o.estimated_delivery_at is not null
         and o.delivered_at > o.estimated_delivery_at
        then true else false
    end as is_delayed #}

    case
        when o.order_status = 'delivered' and o.delivered_at is null then true
        else false
    end as is_delivery_date_missing,

    case
        when o.delivered_at is null then null
        else datediff(o.delivered_at, o.purchased_at)
    end as delivery_days,

    case
        when o.estimated_delivery_at is null then null
        else datediff(o.estimated_delivery_at, o.purchased_at)
    end as estimated_delivery_days,

    case
        when o.delivered_at is null or o.estimated_delivery_at is null then null
        when o.delivered_at <= o.estimated_delivery_at then true
        else false
    end as is_delivered_on_time,

    case
        when o.delivered_at is null or o.estimated_delivery_at is null then null
        when o.delivered_at > o.estimated_delivery_at then true
        else false
    end as is_delayed


from orders o
left join items_agg i on o.order_id = i.order_id
left join payments_agg p on o.order_id = p.order_id
left join reviews_agg r on o.order_id = r.order_id
