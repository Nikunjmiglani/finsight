CREATE TABLE public.clean_superstore AS
SELECT
    row_id::INTEGER AS row_id,
    order_id,
    TO_DATE(order_date, 'DD-MM-YYYY') AS order_date,
    TO_DATE(ship_date, 'DD-MM-YYYY') AS ship_date,
    ship_mode,
    customer_id,
    customer_name,
    segment,
    country_region,
    city,
    state_province,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    region,
    product_id,
    category,
    sub_category,
    product_name,
    sales::NUMERIC(12,4) AS sales,
    quantity::INTEGER AS quantity,
    discount::NUMERIC(5,4) AS discount,
    profit::NUMERIC(12,4) AS profit
FROM public.stg_superstore;


SELECT COUNT(*) AS total_records
FROM public.clean_superstore;

SELECT *
FROM public.clean_superstore
LIMIT 10;

CREATE INDEX idx_clean_order_date
ON public.clean_superstore(order_date);

CREATE INDEX idx_clean_customer
ON public.clean_superstore(customer_id);

CREATE INDEX idx_clean_product
ON public.clean_superstore(product_id);

CREATE INDEX idx_clean_region
ON public.clean_superstore(region);


SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT row_id) AS unique_records,
    COUNT(*) FILTER (WHERE sales < 0) AS negative_sales,
    COUNT(*) FILTER (WHERE profit < 0) AS loss_records,
    COUNT(*) FILTER (WHERE ship_date < order_date) AS invalid_shipping_dates
FROM public.clean_superstore;

CREATE OR REPLACE VIEW public.vw_sales_overview AS
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(AVG(profit), 2) AS avg_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct,
    SUM(quantity) AS units_sold
FROM public.clean_superstore;



CREATE OR REPLACE VIEW public.vw_monthly_performance AS
SELECT
    DATE_TRUNC('month', order_date)::DATE AS month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS units_sold,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM public.clean_superstore
GROUP BY DATE_TRUNC('month', order_date)::DATE
ORDER BY month;

SELECT * FROM public.vw_sales_overview;

SELECT * FROM public.vw_monthly_performance
ORDER BY month;


SELECT
    TO_CHAR(month, 'Mon YYYY') AS month,
    total_orders,
    ROUND(total_sales, 2) AS sales,
    ROUND(total_profit, 2) AS profit,
    profit_margin_pct,
    units_sold
FROM public.vw_monthly_performance
ORDER BY month;


SELECT
    category,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS units_sold,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM public.clean_superstore
GROUP BY category
ORDER BY total_sales DESC;

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct,
    SUM(quantity) AS units_sold
FROM public.clean_superstore
GROUP BY category, sub_category
ORDER BY total_profit DESC;


SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM public.clean_superstore
GROUP BY category, sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;


SELECT
    state_province,
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM public.clean_superstore
GROUP BY state_province, region
ORDER BY total_profit DESC;



SELECT
    state_province,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM public.clean_superstore
GROUP BY state_province
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;


SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    SUM(quantity) AS units_purchased
FROM public.clean_superstore
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 20;

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS order_count,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM public.clean_superstore
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-time'
        ELSE 'Repeat'
    END AS customer_type,
    COUNT(*) AS customers,
    ROUND(SUM(total_sales), 2) AS total_sales,
    ROUND(SUM(total_profit), 2) AS total_profit,
    ROUND(AVG(total_sales), 2) AS avg_customer_sales
FROM customer_orders
GROUP BY customer_type
ORDER BY customers DESC;


SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM public.clean_superstore
GROUP BY customer_id, customer_name
ORDER BY total_profit DESC
LIMIT 20;


SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM public.clean_superstore
GROUP BY customer_id, customer_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
LIMIT 20;


CREATE OR REPLACE VIEW public.vw_product_performance AS
SELECT
    product_id,
    product_name,
    category,
    sub_category,
    SUM(quantity) AS units_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount), 4) AS avg_discount,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM public.clean_superstore
GROUP BY
    product_id,
    product_name,
    category,
    sub_category;


CREATE OR REPLACE VIEW public.vw_regional_performance AS
SELECT
    region,
    state_province,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin_pct
FROM public.clean_superstore
GROUP BY region, state_province;





SELECT COUNT(*) FROM public.vw_product_performance;

SELECT COUNT(*) FROM public.vw_regional_performance;

SELECT COUNT(*) FROM public.vw_customer_performance;


SELECT * FROM public.clean_superstore;


SELECT * FROM public.vw_monthly_performance;


SELECT * FROM public.vw_product_performance;

SELECT * FROM public.vw_regional_performance;

SELECT * FROM public.vw_customer_performance;