-- Supermarket Sales Analysis | PostgreSQL
-- Load data into a table named sales before running these queries.
-- The identifiers below preserve the original CSV column names.

-- 1. Overall KPI summary
SELECT
    COUNT(*) AS transactions,
    ROUND(SUM("Sales")::numeric, 2) AS total_sales,
    ROUND(SUM("gross income")::numeric, 2) AS total_gross_income,
    SUM("Quantity") AS total_quantity,
    ROUND(AVG("Sales")::numeric, 2) AS average_transaction_sales,
    ROUND(AVG("Rating")::numeric, 2) AS average_rating
FROM sales;

-- 2. Sales by branch
SELECT "Branch", "City",
       COUNT(*) AS transactions,
       ROUND(SUM("Sales")::numeric, 2) AS total_sales
FROM sales
GROUP BY "Branch", "City"
ORDER BY total_sales DESC;

-- 3. Transaction count by branch
SELECT "Branch", COUNT(*) AS transactions
FROM sales
GROUP BY "Branch"
ORDER BY transactions DESC;

-- 4. Average transaction sales by branch
SELECT "Branch", ROUND(AVG("Sales")::numeric, 2) AS average_transaction_sales
FROM sales
GROUP BY "Branch"
ORDER BY average_transaction_sales DESC;

-- 5. Sales by city
SELECT "City", ROUND(SUM("Sales")::numeric, 2) AS total_sales
FROM sales
GROUP BY "City"
ORDER BY total_sales DESC;

-- 6. Sales and quantity by product line
SELECT "Product line",
       ROUND(SUM("Sales")::numeric, 2) AS revenue,
       SUM("Quantity") AS quantity_sold,
       ROUND(SUM("gross income")::numeric, 2) AS gross_income
FROM sales
GROUP BY "Product line"
ORDER BY revenue DESC;

-- 7. Average unit price by product line
SELECT "Product line",
       ROUND(AVG("Unit price")::numeric, 2) AS average_unit_price
FROM sales
GROUP BY "Product line"
ORDER BY average_unit_price DESC;

-- 8. Average rating by product line
SELECT "Product line",
       ROUND(AVG("Rating")::numeric, 2) AS average_rating
FROM sales
GROUP BY "Product line"
ORDER BY average_rating DESC;

-- 9. Revenue by customer type
SELECT "Customer type",
       COUNT(*) AS transactions,
       ROUND(SUM("Sales")::numeric, 2) AS total_revenue,
       ROUND(AVG("Sales")::numeric, 2) AS average_transaction_sales
FROM sales
GROUP BY "Customer type"
ORDER BY total_revenue DESC;

-- 10. Revenue and average rating by gender
SELECT "Gender",
       COUNT(*) AS transactions,
       ROUND(SUM("Sales")::numeric, 2) AS total_revenue,
       ROUND(AVG("Rating")::numeric, 2) AS average_rating
FROM sales
GROUP BY "Gender"
ORDER BY total_revenue DESC;

-- 11. Payment method preference
SELECT "Payment",
       COUNT(*) AS transactions,
       ROUND(SUM("Sales")::numeric, 2) AS total_sales
FROM sales
GROUP BY "Payment"
ORDER BY transactions DESC;

-- 12. Gross income by branch
SELECT "Branch",
       ROUND(SUM("gross income")::numeric, 2) AS total_gross_income
FROM sales
GROUP BY "Branch"
ORDER BY total_gross_income DESC;

-- 13. Gross income by product line
SELECT "Product line",
       ROUND(SUM("gross income")::numeric, 2) AS total_gross_income
FROM sales
GROUP BY "Product line"
ORDER BY total_gross_income DESC;

-- 14. Gross income as a percentage of sales by product line
SELECT "Product line",
       ROUND(SUM("gross income")::numeric, 2) AS total_gross_income,
       ROUND(SUM("Sales")::numeric, 2) AS total_sales,
       ROUND((SUM("gross income") / NULLIF(SUM("Sales"), 0) * 100)::numeric, 2)
           AS gross_income_percentage
FROM sales
GROUP BY "Product line"
ORDER BY gross_income_percentage DESC;

-- 15. Correlation between sales and gross income
SELECT ROUND(CORR("Sales", "gross income")::numeric, 4)
       AS sales_gross_income_correlation
FROM sales;

-- 16. Compare Member and Normal customer purchase values
SELECT "Customer type",
       COUNT(*) AS transactions,
       ROUND(AVG("Unit price")::numeric, 2) AS average_unit_price,
       ROUND(AVG("Sales")::numeric, 2) AS average_transaction_sales
FROM sales
GROUP BY "Customer type"
ORDER BY average_transaction_sales DESC;

-- 17. Payment method mix within each customer type
SELECT "Customer type", "Payment",
       COUNT(*) AS transactions,
       ROUND(
           COUNT(*) * 100.0 /
           SUM(COUNT(*)) OVER (PARTITION BY "Customer type"),
           2
       ) AS percentage_within_customer_type
FROM sales
GROUP BY "Customer type", "Payment"
ORDER BY "Customer type", percentage_within_customer_type DESC;

-- 18. Top-performing branch within each product line
WITH branch_performance AS (
    SELECT "Product line", "Branch",
           SUM("Sales") AS total_sales,
           RANK() OVER (
               PARTITION BY "Product line"
               ORDER BY SUM("Sales") DESC
           ) AS branch_rank
    FROM sales
    GROUP BY "Product line", "Branch"
)
SELECT "Product line", "Branch",
       ROUND(total_sales::numeric, 2) AS total_sales
FROM branch_performance
WHERE branch_rank = 1
ORDER BY total_sales DESC;

-- 19. Product-line sales across cities
SELECT "Product line", "City",
       ROUND(SUM("Sales")::numeric, 2) AS total_revenue,
       ROUND(AVG("Sales")::numeric, 2) AS average_transaction_sales
FROM sales
GROUP BY "Product line", "City"
ORDER BY "Product line", total_revenue DESC;

-- 20. Daily sales
SELECT TO_DATE("Date", 'MM/DD/YYYY') AS sales_date,
       COUNT(*) AS transactions,
       ROUND(SUM("Sales")::numeric, 2) AS daily_revenue
FROM sales
GROUP BY TO_DATE("Date", 'MM/DD/YYYY')
ORDER BY daily_revenue DESC;

-- 21. Hourly sales
SELECT EXTRACT(HOUR FROM "Time"::time) AS sales_hour,
       COUNT(*) AS transactions,
       ROUND(SUM("Sales")::numeric, 2) AS total_revenue,
       ROUND(AVG("Sales")::numeric, 2) AS average_transaction_sales
FROM sales
GROUP BY EXTRACT(HOUR FROM "Time"::time)
ORDER BY total_revenue DESC;
