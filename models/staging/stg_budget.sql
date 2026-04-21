with source as (
    select * from {{ source('finance', 'raw_budget') }}
),

renamed as (
    select
        cast(budget_id as varchar)        as budget_id,
        cast(department_id as varchar)          as department_id,
        cast(account_id as varchar)             as account_id,
        cast(month as int)                  as month,
        cast(year as int)                   as year,
        cast(budgeted_amount as numeric)        as budgeted_amount
    from source
)

select * from renamed