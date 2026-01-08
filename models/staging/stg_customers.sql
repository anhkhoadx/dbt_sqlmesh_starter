{{ config(materialized='view') }}

with source as (
    select *
    from {{ ref('customers') }}
),
renamed as (
    select
        cast(customer_id as integer) as customer_id,
        cast(customer_name as varchar) as customer_name,
        cast(customer_email as varchar) as customer_email
    from source
)
select * from renamed
