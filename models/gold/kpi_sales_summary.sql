{{ config(materialized='table', schema='GOLD') }}

-- KPI table that provides a monthly sales performance summary
-- by customer segment and region.

-- This model helps answer key business questions such as:
-- - Which customer segments generate the most revenue over time?
-- - How does sales performance vary by region and segment?
-- - What are the monthly trends in revenue, orders and items sold?

-- One record per month, customer market segment, and customer region.

-- Metrics:
-- - Total revenue (net_revenue)
-- - Total items sold (quantity)
-- - Number of distinct orders

SELECT
    DATE_TRUNC('month', order_date) AS order_month,
    c.market_segment,
    c.customer_region,

    SUM(net_revenue) AS revenue,
    SUM(quantity) AS items_sold,
    COUNT(DISTINCT order_id) AS orders

FROM {{ ref('sales_fact') }} s

LEFT JOIN {{ ref('customer_dim') }} c
    ON c.customer_id = s.customer_id

GROUP BY 
DATE_TRUNC('month', order_date),
market_segment,
customer_region

