{{ config(materialized='view') }}

with source as (
    select *
    from {{ ref('orders') }}
),
renamed as (
    select
        cast(order_id as integer) as order_id,
        cast(customer_id as integer) as customer_id,
        cast(order_ts as timestamp) as order_ts,
        cast(amount as double) as amount
    from source
)
select * from renamed
