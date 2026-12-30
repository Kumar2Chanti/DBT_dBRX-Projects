{%- set apples=['gala', 'fuji', 'honeycrisp', 'mcintosh'] -%}

{% for apple in apples %}
    {%if apple != 'mcintosh' %}
        {{apple}} is my favorite apple! 
    {% else %}
        {{apple}} is not my favorite apple.
    {% endif %}
{% endfor %}