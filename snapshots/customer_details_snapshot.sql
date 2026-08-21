{% snapshot customer_details_snapshot %}
    {{
        config(
            database='snap_db'
            ,schema='snap_sch'
            ,alias='customer_details_snapshot_bkp_4'
            ,unique_key='customer_id'
            ,strategy='timestamp'
            ,updated_at ='modified_at'
            ,dbt_valid_to_current="to_timestamp('9999-12-31')"
            ,hard_deletes='new_record'
        )
    }}

    select * from {{ ref('stg_customer_details') }}

{% endsnapshot %}