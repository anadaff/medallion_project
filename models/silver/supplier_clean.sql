{{ config(materialized='table', schema='SILVER') }}

-- Create supplier_clean table from SUPPLIER and NATION tables in BRONZE layer
SELECT

    -- From SUPPLER table
    s.S_SUPPKEY AS supplier_id,
    s.S_NAME AS supplier_name,
    s.S_ADDRESS AS address,
    s.S_PHONE AS phone,
    s.S_ACCTBAL AS account_balance,
    s.S_COMMENT AS comment,

    -- Geographic enrichment from NATION and REGION table
    n.n_name AS supplier_nation,
    r.r_name AS supplier_region

FROM {{ ref('supplier') }} s

LEFT JOIN {{ ref('nation') }} n
    ON s.s_nationkey=n.n_nationkey

LEFT JOIN {{ ref('region') }} r
    ON n.n_regionkey=r.r_regionkey