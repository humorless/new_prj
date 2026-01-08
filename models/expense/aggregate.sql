{% set tables = ['month_1', 'month_2', 'month_3', 'month_4'] %}

{% for table_name in tables %}

    select
        '{{ table_name }}' as source_table,  -- 這裡會標示為 month_1, month_2...
        日期,
        項目,
        金額,
        歸屬,
        類別
    from {{ ref(table_name) }}
    
    {% if not loop.last %} union all {% endif %}

{% endfor %}
