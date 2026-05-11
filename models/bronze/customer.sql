{{ config(materialized='table', schema='BRONZE') }}

SELECT * FROM {{ source('tpch', 'CUSTOMER') }}