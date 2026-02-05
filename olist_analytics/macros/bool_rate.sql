{% macro bool_rate(boolean_expr) %}
avg(case when {{ boolean_expr }} then 1 else 0 end)
{% endmacro %}
