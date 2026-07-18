{{
    config(
        materialized='view'
    )
}}

select
    customer_id
    ,customer_name
    ,city
    ,email
    ,updated_at as modified_at
from {{ source('dev_db_src','customer_details_raw') }}