with source as (
    select * from {{source('finance','raw_chart_of_accounts')}}
),
renamed as (
    select 
     cast(account_id as varchar) as account_id,
     cast(account_name as varchar) as account_name, 
     cast(account_type as varchar) as account_type, 
     cast(category as varchar) as category
     from source
)
select * from renamed