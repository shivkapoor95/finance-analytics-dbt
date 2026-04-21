{% macro variance_pct(actual_amount, budgeted_amount) %}
    case
        when {{ budgeted_amount }} is null or {{ budgeted_amount }} = 0 then null
        else round(({{ actual_amount }} - {{ budgeted_amount }}) / {{ budgeted_amount }} * 100, 2)
    end
{% endmacro %}