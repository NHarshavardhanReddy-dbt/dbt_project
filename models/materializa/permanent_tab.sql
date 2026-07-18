{{
    config(
        materialized='table'
        ,transient=true
    )
}}

select * from {{ ref('ephemeral_cte') }}