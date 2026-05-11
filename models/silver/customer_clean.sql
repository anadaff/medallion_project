{{ config(materialized='table', schema='SILVER') }}

-- Create customer_clean table from CUSTOMER and NATION tables in BRONZE layer
SELECT 
    -- From CUSTOMER table
    c.C_CUSTKEY AS customer_id,
    c.C_NAME AS customer_name,
    c.C_ADDRESS AS address,
    c.C_PHONE AS phone,
    c.C_ACCTBAL AS account_balance,
    c.C_MKTSEGMENT AS market_segment,
    c.C_COMMENT AS comment,

    -- Geographic enrichment from NATION and REGION table
    n.N_NAME AS customer_nation,
    r.r_name AS customer_region

FROM {{ ref('customer') }} c

LEFT JOIN {{ ref('nation') }} n
    ON c.C_NATIONKEY=n.N_NATIONKEY

LEFT JOIN {{ ref('region') }} r
    ON n.n_regionkey=r.r_regionkey
