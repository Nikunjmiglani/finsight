CREATE TABLE stg_superstore (
    row_id TEXT,
    order_id TEXT,
    order_date TEXT,
    ship_date TEXT,
    ship_mode TEXT,
    customer_id TEXT,
    customer_name TEXT,
    segment TEXT,
    country_region TEXT,
    city TEXT,
    state_province TEXT,
    postal_code TEXT,
    region TEXT,
    product_id TEXT,
    category TEXT,
    sub_category TEXT,
    product_name TEXT,
    sales TEXT,
    quantity TEXT,
    discount TEXT,
    profit TEXT
);

SELECT COUNT(*) AS total_records
FROM public.stg_superstore;

SELECT *
FROM public.stg_superstore
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM public.stg_superstore;

SELECT
    row_id,
    order_id,
    customer_name,
    category,
    sales,
    profit
FROM public.stg_superstore
LIMIT 10;

SELECT
    COUNT(*) AS total_rows,
    COUNT(row_id) AS non_null_row_ids,
    COUNT(order_id) AS non_null_order_ids,
    COUNT(sales) AS non_null_sales
FROM public.stg_superstore;

SELECT
    column_name,
    data_type,
    ordinal_position
FROM information_schema.columns
WHERE table_name = 'stg_superstore'
  AND table_schema = 'public'
  
SELECT COUNT(*) 
FROM public.stg_superstore;
ORDER BY ordinal_position;

SELECT COUNT(*) 
FROM public.stg_superstore;

SELECT
    COUNT(*) AS total_rows,
    COUNT(row_id) AS valid_row_ids,
    COUNT(order_id) AS valid_order_ids,
    COUNT(customer_name) AS valid_customer_names,
    COUNT(category) AS valid_categories,
    COUNT(sales) AS valid_sales,
    COUNT(profit) AS valid_profits
FROM public.stg_superstore;

SELECT
    COUNT(*) AS total_rows,
    COUNT(row_id) AS row_id,
    COUNT(order_id) AS order_id,
    COUNT(order_date) AS order_date,
    COUNT(customer_id) AS customer_id,
    COUNT(customer_name) AS customer_name,
    COUNT(segment) AS segment,
    COUNT(category) AS category,
    COUNT(product_name) AS product_name,
    COUNT(sales) AS sales,
    COUNT(quantity) AS quantity,
    COUNT(discount) AS discount,
    COUNT(profit) AS profit
FROM public.stg_superstore;

SELECT
    CASE
        WHEN row_id IS NULL THEN 'Missing row_id'
        ELSE 'Present row_id'
    END AS batch,
    COUNT(*) AS records,
    COUNT(segment) AS segment_filled,
    COUNT(category) AS category_filled,
    COUNT(customer_name) AS customer_filled,
    COUNT(product_name) AS product_filled
FROM public.stg_superstore
GROUP BY 1;

CREATE TABLE public.stg_superstore_backup AS
SELECT *
FROM public.stg_superstore;

DELETE FROM public.stg_superstore
WHERE row_id IS NULL;

SELECT
    COUNT(*) AS total_rows,
    COUNT(row_id) AS row_ids,
    COUNT(order_id) AS order_ids,
    COUNT(customer_name) AS customer_names,
    COUNT(product_name) AS product_names,
    COUNT(category) AS categories,
    COUNT(sales) AS sales,
    COUNT(profit) AS profits
FROM public.stg_superstore;



SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_ids,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_dates,
    COUNT(*) FILTER (WHERE sales IS NULL) AS missing_sales,
    COUNT(*) FILTER (WHERE profit IS NULL) AS missing_profit,
    COUNT(*) FILTER (WHERE category IS NULL) AS missing_categories
FROM public.stg_superstore;

SELECT
    category,
    COUNT(*) AS total_products,
    ROUND(SUM(sales::numeric), 2) AS total_sales,
    ROUND(SUM(profit::numeric), 2) AS total_profit
FROM public.stg_superstore
GROUP BY category
ORDER BY total_sales DESC;



SELECT
    COUNT(*) AS loss_making_records,
    ROUND(SUM(profit::numeric), 2) AS total_loss
FROM public.stg_superstore
WHERE profit::numeric < 0;

SELECT
    order_date,
    ship_date,
    sales,
    quantity,
    discount,
    profit,
    postal_code
FROM public.stg_superstore
LIMIT 10;

SELECT
    column_name,
    data_type,
    ordinal_position
FROM information_schema.columns
WHERE table_schema = 'public'
AND table_name = 'stg_superstore'
ORDER BY ordinal_position;


