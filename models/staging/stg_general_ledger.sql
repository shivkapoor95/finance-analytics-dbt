with source as (
    select * from {{ source('finance', 'raw_general_ledger') }}
),

renamed as (
    select
        cast(transaction_id as varchar)   as transaction_id,
        cast(department_id as varchar)    as department_id,
        cast(account_id as varchar)       as account_id,
        cast(transaction_date as date)    as transaction_date,
        cast(amount as numeric)           as amount,
        cast(description as varchar)      as description
    from source
)

select * from renamed