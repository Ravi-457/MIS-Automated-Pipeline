CREATE TABLE sales (
    row_id INTEGER,
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name TEXT,
    sales NUMERIC(12,4),
    quantity INTEGER,
    discount NUMERIC(8,4),
    profit NUMERIC(12,4)
);
DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    "Row ID" INTEGER,
    "Order ID" VARCHAR(50),
    "Order Date" DATE,
    "Ship Date" DATE,
    "Ship Mode" VARCHAR(50),
    "Customer ID" VARCHAR(50),
    "Customer Name" VARCHAR(100),
    "Segment" VARCHAR(50),
    "Country" VARCHAR(100),
    "City" VARCHAR(100),
    "State" VARCHAR(100),
    "Postal Code" INTEGER,
    "Region" VARCHAR(50),
    "Product ID" VARCHAR(50),
    "Category" VARCHAR(100),
    "Sub-Category" VARCHAR(100),
    "Product Name" TEXT,
    "Sales" NUMERIC(12,4),
    "Quantity" INTEGER,
    "Discount" NUMERIC(8,4),
    "Profit" NUMERIC(12,4)
);
select * from sales

1.Total Sales

SELECT
    ROUND(SUM("Sales"), 2) AS total_sales
FROM sales;

2. Total Profit

SELECT ROUND(SUM("Profit"), 2) AS total_profit
FROM sales;

3. Total Orders

SELECT COUNT(DISTINCT "Order ID") AS total_orders
FROM sales;

4. Total Unique Customers

SELECT COUNT(DISTINCT "Customer ID") AS total_customers
FROM sales;

5. Profit Margin Percentage

SELECT
    ROUND(
        SUM("Profit") / NULLIF(SUM("Sales"), 0) * 100,
        2
    ) AS profit_margin_percentage
FROM sales;

6. Average Order Value (AOV)

SELECT
    ROUND(
        SUM("Sales") / NULLIF(COUNT(DISTINCT "Order ID"), 0),
        2
    ) AS average_order_value
FROM sales;

7. Yearly Sales and Profit Analysis

SELECT
    EXTRACT(YEAR FROM "Order Date") AS year,
    ROUND(SUM("Sales"), 2) AS total_sales,
    ROUND(SUM("Profit"), 2) AS total_profit,
    COUNT(DISTINCT "Order ID") AS total_orders
FROM sales
GROUP BY EXTRACT(YEAR FROM "Order Date")
ORDER BY year;

8. Monthly Sales and Profit Analysis

SELECT
    TO_CHAR("Order Date", 'YYYY-MM') AS month,
    ROUND(SUM("Sales"), 2) AS total_sales,
    ROUND(SUM("Profit"), 2) AS total_profit
FROM sales
GROUP BY TO_CHAR("Order Date", 'YYYY-MM')
ORDER BY month;

9. Region-wise Sales and Profit

SELECT
    "Region",
    ROUND(SUM("Sales"), 2) AS total_sales,
    ROUND(SUM("Profit"), 2) AS total_profit
FROM sales
GROUP BY "Region"
ORDER BY total_sales DESC;

11. Top 10 Customers by Sales

SELECT
    "Customer Name",
    ROUND(SUM("Sales"), 2) AS total_sales,
    ROUND(SUM("Profit"), 2) AS total_profit
FROM sales
GROUP BY "Customer Name"
ORDER BY total_sales DESC
LIMIT 10;

12.Top 10 products by sales

SELECT
    "Product Name",
    ROUND(SUM("Sales"), 2) AS total_sales,
    ROUND(SUM("Profit"), 2) AS total_profit,
    SUM("Quantity") AS total_quantity
FROM sales
GROUP BY "Product Name"
ORDER BY total_sales DESC
LIMIT 10;