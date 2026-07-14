-- ================================================================
-- Fact Table: fct_revenue
-- ================================================================
-- Purpose: Revenue fact table for financial analysis
-- Grain: One row per order
-- Dimensions: dim_customer, dim_product, dim_date
-- ================================================================

SELECT
    o.order_id,
    o.customer_id,
    o.product_id,
    d.date_id AS order_date_id,
    o.quantity,
    o.unit_price,
    o.total_amount,
    o.order_status AS status,
    o.payment_method,
    -- Revenue metrics
    CASE
        WHEN o.order_status IN ('DELIVERED', 'SHIPPED', 'CONFIRMED')
        THEN o.total_amount
        ELSE 0
    END AS recognized_revenue,
    CASE
        WHEN o.order_status = 'CANCELLED'
        THEN o.total_amount
        ELSE 0
    END AS cancelled_revenue,
    CASE
        WHEN o.order_status = 'RETURNED'
        THEN o.total_amount
        ELSE 0
    END AS returned_revenue,
    -- Timestamps
    o.order_timestamp,
    o.order_date,
    CURRENT_TIMESTAMP AS _loaded_at
FROM {{ ref('stg_orders') }} o
LEFT JOIN {{ ref('dim_date') }} d
    ON o.order_date = d.full_date
