-- ================================================================
-- Dimension: dim_customer
-- ================================================================
-- Purpose: Customer dimension with lifetime metrics
-- SCD Type: Type 1 (latest values, no history)
-- ================================================================

SELECT
    c.customer_id,
    c.name AS customer_name,
    c.email,
    c.segment AS customer_segment,
    -- Lifetime metrics
    COALESCE(agg.total_orders, 0) AS total_orders,
    COALESCE(agg.total_spend, 0) AS total_spend,
    COALESCE(agg.avg_order_value, 0) AS avg_order_value,
    agg.first_order_date,
    agg.last_order_date,
    -- Customer tenure
    DATEDIFF('day', agg.first_order_date, CURRENT_DATE) AS customer_tenure_days,
    -- Customer value segment
    CASE
        WHEN COALESCE(agg.total_spend, 0) >= 5000 THEN 'PLATINUM'
        WHEN COALESCE(agg.total_spend, 0) >= 2000 THEN 'GOLD'
        WHEN COALESCE(agg.total_spend, 0) >= 500 THEN 'SILVER'
        ELSE 'BRONZE'
    END AS value_segment,
    CURRENT_TIMESTAMP AS _loaded_at
FROM {{ ref('stg_customers') }} c
LEFT JOIN (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(total_amount) AS total_spend,
        AVG(total_amount) AS avg_order_value,
        MIN(order_date) AS first_order_date,
        MAX(order_date) AS last_order_date
    FROM {{ ref('stg_orders') }}
    WHERE order_status NOT IN ('CANCELLED', 'RETURNED')
    GROUP BY customer_id
) agg ON c.customer_id = agg.customer_id
