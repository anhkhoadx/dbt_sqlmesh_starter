{{ config(materialized='view') }}

select
  c.customer_id,
  c.customer_name,
  count(o.order_id) as order_count,
  sum(o.amount) as total_revenue
from {{ ref('dim_customers') }} c
left join {{ ref('fct_orders') }} o
  on o.customer_id = c.customer_id
group by 1,2
order by total_revenue desc
