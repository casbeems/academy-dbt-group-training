select SUM(lifetime_value) as total_lifetime_value
from {{ ref('stg_jaffle_shop_customers') }}