------------------------------------------------------
-- Define the expected record counts for each table
------------------------------------------------------
{% set expected_counts = {
  'customers': 50,
  'Employees': 20,
  'Stores': 10,
  'Suppliers': 5,
  'Products': 100,
  'OrderItems': 1000,
  'Orders': 200
} %}

-- Test the count of records in each table
{% for table, expected_count in expected_counts.items() %}
  SELECT '{{ table }}' AS table_name,
    (SELECT COUNT(*) FROM {{ source('landing', table) }}) AS record_count,
    {{ expected_count }} AS expected_count
  WHERE (SELECT COUNT(*) FROM {{ source('landing', table) }}) < {{ expected_count }}
  {% if not loop.last %} UNION ALL {% endif %}
{% endfor %}

--------------------------------------------------
-- Compiles to the following
--------------------------------------------------  
SELECT 'customers' AS table_name,
  (SELECT COUNT(*) FROM landing.customers) AS record_count,
  50 AS expected_count
WHERE (SELECT COUNT(*) FROM landing.customers) < 50
 UNION ALL 
SELECT 'Employees' AS table_name,
  (SELECT COUNT(*) FROM landing.Employees) AS record_count,
  20 AS expected_count
WHERE (SELECT COUNT(*) FROM landing.Employees) < 20
 UNION ALL 
SELECT 'Stores' AS table_name,
  (SELECT COUNT(*) FROM landing.Stores) AS record_count,
  10 AS expected_count
WHERE (SELECT COUNT(*) FROM landing.Stores) < 10
 UNION ALL 
SELECT 'Suppliers' AS table_name,
  (SELECT COUNT(*) FROM landing.Suppliers) AS record_count,
  5 AS expected_count
WHERE (SELECT COUNT(*) FROM landing.Suppliers) < 5
 UNION ALL 
SELECT 'Products' AS table_name,
  (SELECT COUNT(*) FROM landing.Products) AS record_count,
  100 AS expected_count
WHERE (SELECT COUNT(*) FROM landing.Products) < 100
 UNION ALL 
SELECT 'OrderItems' AS table_name,
  (SELECT COUNT(*) FROM landing.OrderItems) AS record_count,
  1000 AS expected_count
WHERE (SELECT COUNT(*) FROM landing.OrderItems) < 1000
 UNION ALL 
SELECT 'Orders' AS table_name,
  (SELECT COUNT(*) FROM landing.Orders) AS record_count,
  200 AS expected_count
WHERE (SELECT COUNT(*) FROM landing.Orders) < 200
;
