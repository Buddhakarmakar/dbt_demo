{{ config(
    materialized = 'table'
) }}

SELECT
    *
FROM
    dbt_schema.raw_orders
WHERE
    order_id IS NOT NULL
