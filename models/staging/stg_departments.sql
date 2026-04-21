with source as (
    select * from {{ source('finance','raw_departments')}}
),
renamed as ( select
        cast(department_id as varchar)   as department_id,
        cast(department_name as varchar) as department_name,
        cast(cost_center as varchar)     as cost_center
    from source )
select * from renamed