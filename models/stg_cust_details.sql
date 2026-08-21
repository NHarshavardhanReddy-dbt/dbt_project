{{
    config(
        materialized='table'
    )
}}

select * from {{ source('ipl_src', 'customer_details_raw') }}