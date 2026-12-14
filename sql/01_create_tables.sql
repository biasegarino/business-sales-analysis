-- Project: Business Sales Analysis
-- Purpose: Create the raw sales table
-- Database: Supabase PostgreSQL
--
-- Note: Run this only when setting up a new database.
-- The table already exists in our current Supabase project.

CREATE TABLE public.sales_raw (
    "Row ID" INTEGER PRIMARY KEY,
    "Order ID" TEXT,
    "Order Date" TEXT,
    "Ship Date" TEXT,
    "Ship Mode" TEXT,
    "Customer ID" TEXT,
    "Customer Name" TEXT,
    "Segment" TEXT,
    "Country" TEXT,
    "City" TEXT,
    "State" TEXT,
    "Postal Code" TEXT,
    "Region" TEXT,
    "Product ID" TEXT,
    "Category" TEXT,
    "Sub-Category" TEXT,
    "Product Name" TEXT,
    "Sales" NUMERIC(12,2)
);