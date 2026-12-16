-- Dashboard: sales_orders_test_jsonline_sales_summary_by_category
-- Made in DataFlow's Dashboard Builder. NOT part of the pipeline: these are the queries behind
-- each chart. Open this file in the SQL editor to see or rerun them. Charts read Gold tables only.

-- Chart 1: Average Unit Price by Category (bar)
SELECT `category` AS label, avg(`avg_unit_price`) AS value FROM `rohit_demo`.`gold`.`sales_orders_test_jsonline_sales_summary_by_category` GROUP BY `category` ORDER BY value DESC LIMIT 10;

-- Chart 2: Total Quantity Sold by Category (bar)
SELECT `category` AS label, sum(`total_quantity`) AS value FROM `rohit_demo`.`gold`.`sales_orders_test_jsonline_sales_summary_by_category` GROUP BY `category` ORDER BY value DESC LIMIT 10;
