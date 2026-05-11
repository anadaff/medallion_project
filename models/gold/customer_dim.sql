{{ config(materialized='table', schema='GOLD') }}

SELECT

    customer_id,
    customer_name,
    address,
    phone,
    account_balance,
    market_segment,
    customer_nation,
    customer_region,
    comment

FROM {{ ref('customer_clean') }}