with base as (
    select *
    from {{ source('jaffle_shop', 'customers') }}
),

customers as (
select 
    id as customer_id,
    first_name as first_name,
    last_name as last_name
from base
)

select 
c.*,

from customers c
group by c.customer_id, c.first_name, c.last_name