{{ config(materialized='table', schema='GOLD') }}

-- KPI table that supports comparison of logistics performance, including delivery speed,
-- delay rates and shipping reliability across different segments.

-- This model is designed for BI tools and dashboards and allows users to answer questions such as:
-- - How does delivery performance vary by month?
-- - Which shipping modes are the most efficient?
-- - Which supplier and customer regions experience higher delays?
-- - What is the trend in late shipments over time?

-- One record per month, ship mode, supplier region and customer region

-- - Average shipping and delivery times
-- - Late shipment counts and rates
-- - Min/max delivery performance metrics

select 
    DATE_TRUNC('month', order_date) AS order_month,
    ship_mode,

    sp.supplier_region,
    c.customer_region,

    AVG(total_shipping_days) AS avg_shipping_days,
    AVG(order_to_delivery_days) AS avg_order_to_delivery_days,
    SUM(late_shipment_flag) AS total_late_shipments,
    ROUND(
            SUM(late_shipment_flag) / COUNT(*) * 100,
            2
        ) AS late_shipment_rate_pct, 
    MAX(order_to_delivery_days) AS max_delivery_time,
    MIN(order_to_delivery_days) AS fastest_delivery_time
FROM {{ ref('sales_fact') }} s

LEFT JOIN {{ ref('customer_dim') }} c
    ON c.customer_id = s.customer_id

LEFT JOIN {{ ref('supplier_dim') }} sp
    ON sp.supplier_id = s.supplier_id

GROUP BY 
    DATE_TRUNC('month', order_date),
    ship_mode,
    supplier_region,
    customer_region