{{ config(materialized='table', schema='SILVER') }}

SELECT
    -- From ORDERS
    o.O_ORDERKEY AS order_id,
    CASE
        WHEN o.o_orderstatus = 'F' THEN 'Fulfilled'
        WHEN o.o_orderstatus = 'P' THEN 'Partially Fulfilled'
        WHEN o.o_orderstatus = 'O' THEN 'Open'
    END AS order_status,
    o.O_TOTALPRICE AS order_total_price,
    o.O_ORDERDATE AS order_date,
    o.O_ORDERPRIORITY AS order_priority,
    -- Customer key
    o.o_custkey AS customer_id,

    -- Line item details
    l.l_linenumber AS line_number,
    l.l_quantity AS quantity,
    l.l_extendedprice AS extended_price,
    l.l_discount AS discount,
    l.l_tax AS tax_pct,
    -- Flag returns
    CASE
        WHEN l.l_returnflag = 'R' THEN 1
        ELSE 0
    END AS returned_flag,
    l.l_shipdate AS ship_date,
    l.l_commitdate AS commit_date,
    l.l_receiptdate AS receipt_date,
    l.l_shipmode AS ship_mode,
    -- Supplier key
    l.l_suppkey AS supplier_id

FROM {{ ref('lineitem') }} l

LEFT JOIN {{ ref('orders') }} o
    ON l.l_orderkey = o.o_orderkey
