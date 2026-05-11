{{ config(materialized='table', schema='GOLD') }}

SELECT

    -- KEYS
    order_id,
    line_number,
    customer_id,
    supplier_id,

    -- DATES
    order_date,
    ship_date,
    commit_date,
    receipt_date,

    -- ORDER INFO
    order_status,
    order_priority,
    ship_mode,

    -- PRODUCT / LINE ITEM
    quantity,
    extended_price,
    discount,
    tax_pct,

    -- Derived business metrics
    extended_price * discount AS discount_amount,
    extended_price * (1 - discount) AS net_revenue,
    
    -- Delivery info
    DATEDIFF('day', ship_date, receipt_date) AS total_shipping_days,
    DATEDIFF('day', order_date, receipt_date) AS order_to_delivery_days,
    CASE
        WHEN receipt_date > commit_date
        THEN 1
        ELSE 0
    END AS late_shipment_flag,
    returned_flag

FROM {{ ref('sales_enriched') }}