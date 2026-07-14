-- ================================================================
-- Staging Model: stg_orders
-- ================================================================
-- Source: Bronze/Silver orders table
-- Purpose: 1:1 source mapping with standardized column names
-- Grain: One row per order
-- ================================================================

SELECT
    order_id,
    customer_id,
    product_id,
    CAST(quantity AS INTEGER) AS quantity,
    CAST(unit_price AS DECIMAL(10, 2)) AS unit_price,
    CAST(quantity * unit_price AS DECIMAL(10, 2)) AS total_amount,
    CAST(order_timestamp AS TIMESTAMP) AS order_timestamp,
    CAST(order_timestamp AS DATE) AS order_date,
    UPPER(TRIM(status)) AS order_status,
    UPPER(TRIM(payment_method)) AS payment_method,
    -- Audit columns
    CURRENT_TIMESTAMP AS _loaded_at,
    'dataforge-analytics' AS _source_system
FROM {{ source('silver', 'orders') }}
WHERE order_id IS NOT NULL
