with orders as (select * from {{ ref('stg_stripe_payments') }}),

pre as (
select 
order_id, 
sum(p.amount) as amount
from orders
left join {{ ref('stg_stripe_payments') }} as payments
on orders.payment_id = payments.payment_id
group by  order_id
)

select 
* 
from 
pre
left join {{ ref('stg_jaffle_shop_customers') }} as c
on pre.order_id = c.pre