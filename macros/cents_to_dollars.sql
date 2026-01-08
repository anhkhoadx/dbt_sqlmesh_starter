{% macro cents_to_dollars(cents_col) %}
    ({{ cents_col }} / 100.0)
{% endmacro %}
