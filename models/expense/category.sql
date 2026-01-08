SELECT 
    source_table,
    歸屬,
    SUM(金額) as 總金額,
    ROUND(SUM(金額) * 100.0 / SUM(SUM(金額)) OVER(PARTITION BY source_table), 2) as 支出佔比
FROM clean_data
GROUP BY 1, 2
ORDER BY 1
