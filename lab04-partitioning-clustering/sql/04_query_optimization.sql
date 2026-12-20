SELECT
  customer_id,
  SUM(amount) AS total_spent
FROM
  `curso-gcp-bigquery-518100.lab04_dataset.transactions_optimized`
WHERE
  transaction_date = '2026-03-03'
  AND store_id = 'STORE_B'
GROUP BY
  customer_id;
