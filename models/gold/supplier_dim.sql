{{ config(materialized='table', schema='GOLD') }}

SELECT
    supplier_id,
    supplier_name,
    address,
    phone,
    account_balance,
    supplier_nation,
    supplier_region,
    comment

FROM {{ ref('supplier_clean') }}