-- Dashboard: sales_order_test
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: total_revenue vs category (line)
SELECT `category` AS label, sum(`total_revenue`) AS value FROM `rohit_demo`.`gold`.`sales_orders_test_by_category_city` GROUP BY `category` ORDER BY label LIMIT 20;

-- Chart 2: Industry vs average employee count (bar)
SELECT `industry` AS label, sum(`avg_employee_count`) AS value FROM `rohit_demo`.`gold`.`company_data_by_industry_city` GROUP BY `industry` ORDER BY label LIMIT 20;

-- Chart 3: total revenue vs city (pie)
SELECT `city` AS label, sum(`total_revenue`) AS value FROM `rohit_demo`.`gold`.`company_data_by_industry_city` GROUP BY `city` ORDER BY label LIMIT 20;

-- Chart 4: Total Revenue (kpi)
SELECT sum(`total_revenue`) AS value FROM `rohit_demo`.`gold`.`company_data_by_industry_city`;
