{{ config(
    materialized = 'table'
) }}

SELECT
    state,
    COUNT(*) AS order_count
FROM
    {{ ref('orders_postgres') }}
GROUP BY
    state
ORDER BY
    COUNT(*) DESC
