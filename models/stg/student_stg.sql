{{
    config(
        materialized='incremental',
        incremental_strategy='append',
        tags='dev_sch_models',
        on_schema_change='ignore'
    )
}}

with max_process_id as (

    {% if is_incremental() %}
        select coalesce(max(process_id), 0) as process_id 
        from {{ this }}
    {% else %}
        select 0 as process_id
    {% endif %}

)

select
    max_process_id.process_id + 1 as process_id
  ,s.*
   , current_timestamp() as rec_create_ts
from {{ source('dev_db_src','student_raw') }} s
cross join max_process_id