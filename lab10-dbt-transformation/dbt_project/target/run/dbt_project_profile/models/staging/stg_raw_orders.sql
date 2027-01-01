

  create or replace view `curso-gcp-bigquery-518100`.`lab10_analytics`.`stg_raw_orders`
  OPTIONS()
  as WITH source AS (
  SELECT * FROM `curso-gcp-bigquery-518100`.`lab10_raw`.`raw_orders`
)

SELECT
  order_id,
  customer_id,
  -- dbt se encarga de convertir la fecha en cadena de texto a un formato tipo DATE real
  PARSE_DATE('%Y-%m-%d', order_date) AS order_date,
  amount,
  COALESCE(status, 'unknown') AS status
FROM source;

