{{
    config(
        materialized='ephemeral'
    )
}}

with fisrt_emp as (
    select 1 as id, 'Harsha' as name, 518145 as zipcode
)
,second_emp as (
    select 2 as id, 'Prabhas' as name, 518145 as zipcode
)
,final as (
    select * from fisrt_emp
    union all
    select * from second_emp
)

select * from final