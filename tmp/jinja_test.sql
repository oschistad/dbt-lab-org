{% set test = 40 %}
The result of this test is:
{% if test >= 40 %}
True
{% else %}
False
{% endif %}

{% for i in range(10) %}
    select {{ i }} as number {%if not loop.last%} union all {% endif %}
{% endfor%}