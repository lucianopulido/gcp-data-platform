SELECT
  request_method,
  COUNT(*) AS total_requests,
  AVG(bytes_sent) AS avg_bytes_sent
FROM
  `curso-gcp-bigquery-518100.lab03_dataset.external_web_logs`
GROUP BY
  request_method;
