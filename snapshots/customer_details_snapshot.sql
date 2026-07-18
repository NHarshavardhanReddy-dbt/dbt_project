{% snapshot customer_details_snapshot %}
    {{
        config(
            database='snap_db'
            ,schema='snap_sch'
            ,alias='customer_details_snapshot'
            ,unique_key='customer_id'
            ,strategy='timestamp'
            ,updated_at ='modified_at'
        )
    }}

    select * from {{ ref('stg_customer_details') }}

{% endsnapshot %}