SELECT 
        source_table,
        日期,
        COALESCE(類別, '未分類') AS 類別,
        COALESCE(金額, 0) AS 金額,
        歸屬,
        -- 計算如果是「一半」，該筆資料對個人而言的負擔額
        CASE WHEN 歸屬 = '一半' THEN 金額 / 2 ELSE 金額 END AS 個人應負擔金額
    FROM {{ ref("aggregate") }} 
    WHERE 項目 IS NOT NULL  -- 排除空行
