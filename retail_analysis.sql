
-- Retail Sales and Customer Analysis
-- Source table: retail_sales
-- The table contains cleaned, completed transactions with valid customer IDs.

-- 1. Overall sales summary
SELECT
    COUNT(*) AS cleaned_transaction_rows,
    COUNT(DISTINCT InvoiceNo) AS unique_invoices,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    ROUND(SUM(SalesAmount), 2) AS total_sales
FROM retail_sales;


-- 2. Monthly sales and order trend
SELECT
    strftime('%Y-%m', InvoiceDate) AS sales_month,
    ROUND(SUM(SalesAmount), 2) AS total_sales,
    COUNT(DISTINCT InvoiceNo) AS unique_orders
FROM retail_sales
GROUP BY sales_month
ORDER BY sales_month;


-- 3. Top products by revenue
SELECT
    Description,
    SUM(Quantity) AS units_sold,
    ROUND(SUM(SalesAmount), 2) AS total_sales,
    COUNT(DISTINCT InvoiceNo) AS orders_containing_product
FROM retail_sales
GROUP BY Description
ORDER BY total_sales DESC
LIMIT 10;


-- 4. Top countries by sales
SELECT
    Country,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    COUNT(DISTINCT InvoiceNo) AS unique_orders,
    ROUND(SUM(SalesAmount), 2) AS total_sales
FROM retail_sales
GROUP BY Country
ORDER BY total_sales DESC
LIMIT 10;


-- 5. Top customers by sales
SELECT
    CustomerID,
    Country,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    ROUND(SUM(SalesAmount), 2) AS total_sales,
    ROUND(
        SUM(SalesAmount) / COUNT(DISTINCT InvoiceNo),
        2
    ) AS average_order_value
FROM retail_sales
GROUP BY CustomerID, Country
ORDER BY total_sales DESC
LIMIT 10;


-- 6. RFM customer segmentation
WITH customer_rfm AS (
    SELECT
        CustomerID,
        CAST(
            julianday((SELECT MAX(InvoiceDate) FROM retail_sales))
            - julianday(MAX(InvoiceDate))
            AS INTEGER
        ) AS recency_days,
        COUNT(DISTINCT InvoiceNo) AS frequency,
        ROUND(SUM(SalesAmount), 2) AS monetary_value
    FROM retail_sales
    GROUP BY CustomerID
),
rfm_scores AS (
    SELECT
        *,
        NTILE(4) OVER (ORDER BY recency_days DESC) AS recency_score,
        NTILE(4) OVER (ORDER BY frequency) AS frequency_score,
        NTILE(4) OVER (ORDER BY monetary_value) AS monetary_score
    FROM customer_rfm
)
SELECT
    CASE
        WHEN recency_score = 4
             AND frequency_score >= 3
             AND monetary_score >= 3
        THEN 'Champions'
        WHEN recency_score >= 3
             AND frequency_score >= 2
        THEN 'Loyal Customers'
        WHEN recency_score = 1
             AND frequency_score >= 3
        THEN 'At Risk'
        ELSE 'Other Customers'
    END AS customer_segment,
    COUNT(*) AS customer_count,
    ROUND(AVG(monetary_value), 2) AS average_sales_per_customer,
    ROUND(SUM(monetary_value), 2) AS total_segment_sales
FROM rfm_scores
GROUP BY customer_segment
ORDER BY total_segment_sales DESC;
