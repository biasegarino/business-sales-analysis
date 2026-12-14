SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT "Order ID") AS unique_orders,
    COUNT(DISTINCT "Customer ID") AS unique_customers,
    MIN("Sales") AS minimum_sales,
    MAX("Sales") AS maximum_sales,
    SUM("Sales") AS total_sales
FROM public.sales_raw;