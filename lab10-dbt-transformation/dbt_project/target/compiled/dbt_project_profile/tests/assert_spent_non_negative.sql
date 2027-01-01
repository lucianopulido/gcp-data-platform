-- Test personalizado de dbt: Comprobar que ninguna orden completada tenga un importe negativo
-- Cualquier fila devuelta por esta consulta se interpretará como un fallo en la integridad

SELECT
  order_id,
  amount
FROM `curso-gcp-bigquery-518100`.`lab10_analytics`.`stg_raw_orders`
WHERE status = 'completed' AND amount < 0