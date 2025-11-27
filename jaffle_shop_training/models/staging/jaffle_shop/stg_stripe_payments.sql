with base as (select * from {{ source('jaffle_shop', 'payments') }})

select 
    id as payment_id,
    orderid as order_id,
    paymentmethod as payment_method,
    amount / 100 as amount
from base