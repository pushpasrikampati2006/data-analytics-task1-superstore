-- Query 1: Total Sales and Profit by Region
SELECT region,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM superstore
WHERE region IS NOT NULL AND region <> ''
GROUP BY region
ORDER BY total_sales DESC;

-- Query 2: Top 5 Most Profitable Products
SELECT product_name,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM superstore
WHERE product_name IS NOT NULL AND product_name <> ''
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 5;

-- Query 3: Monthly Sales Trend
SELECT substr(order_date, -4) || '-' ||
       printf('%02d', substr(replace(order_date, '-', '/'), 1,
              instr(replace(order_date, '-', '/'), '/') - 1)) AS month,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit
FROM superstore
WHERE order_date IS NOT NULL AND order_date <> ''
GROUP BY 1
ORDER BY 1;

-- Query 4: Sales and Profit by Category
SELECT category,
       ROUND(SUM(sales), 2) AS total_sales,
       ROUND(SUM(profit), 2) AS total_profit,
       COUNT(DISTINCT order_id) AS total_orders
FROM superstore
WHERE category IS NOT NULL AND category <> ''
GROUP BY category
ORDER BY total_sales DESC;

-- Query 5: Discount Impact on Profit
SELECT discount,
       COUNT(DISTINCT order_id) AS total_orders,
       ROUND(AVG(profit), 2) AS avg_profit,
       ROUND(SUM(profit), 2) AS total_profit
FROM superstore
WHERE discount IS NOT NULL AND discount <> ''
GROUP BY discount
ORDER BY CAST(discount AS REAL);