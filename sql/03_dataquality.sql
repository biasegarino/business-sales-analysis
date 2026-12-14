SELECT
    COUNT(*) AS total_rows,

    COUNT(*) - COUNT("Order ID") AS missing_order_ids,

    COUNT(*) - COUNT("Customer ID") AS missing_customer_ids,

    COUNT(*) - COUNT("Sales") AS missing_sales,

    COUNT(*) - COUNT(DISTINCT "Row ID") AS duplicate_row_ids,

    COUNT(*) FILTER (
        WHERE "Sales" <= 0
    ) AS invalid_sales

FROM public.sales_raw;