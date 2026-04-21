with actuals as (
    select
        department_id,
        account_id,
        date_part('month', transaction_date) as month,
        date_part('year', transaction_date)  as year,
        sum(amount)                          as actual_amount
    from {{ ref('stg_general_ledger') }}
    group by department_id, account_id, month, year
),

budget as (
    select
        department_id,
        account_id,
        month,
        year,
        sum(budgeted_amount) as budgeted_amount
    from {{ ref('stg_budget') }}
    group by department_id, account_id, month, year
),

joined as (
    select
        coalesce(a.department_id, b.department_id) as department_id,
        coalesce(a.account_id, b.account_id)       as account_id,
        coalesce(a.month, b.month)                 as month,
        coalesce(a.year, b.year)                   as year,
        a.actual_amount,
        b.budgeted_amount,
        coalesce(a.actual_amount, 0) - coalesce(b.budgeted_amount, 0) as variance,
        {{ variance_pct('a.actual_amount', 'b.budgeted_amount') }} as variance_pct
    from actuals a
    full outer join budget b
        on  a.department_id = b.department_id
        and a.account_id    = b.account_id
        and a.month         = b.month
        and a.year          = b.year
)

select * from joined