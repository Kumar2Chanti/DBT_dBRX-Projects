{% set inc_flag=1 %}
{% set last_load=3 %}
{% set column_nanmes=["sales_id","date_sk","gross_amount"] %}
select
{% for i in column_nanmes %}
    {{ i }}
    {% if not loop.last %},{% endif %}
{% endfor %}
from {{ ref('bronze_sales') }}
{% if inc_flag==1 %}
    where date_sk > {{ last_load }}
{% endif %}