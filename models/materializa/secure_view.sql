{{
    config(
        materialized='view'
        ,secure='true'
    )
}}

select 1 as id, 'Harsha' as name, 518145 as zipcode