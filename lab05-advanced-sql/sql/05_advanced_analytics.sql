CREATE TEMP FUNCTION CategorizeSale(amount FLOAT64) AS (
  CASE
    WHEN amount >= 150.0 THEN 'High Value'
    WHEN amount >= 50.0 AND amount < 150.0 THEN 'Medium Value'
    ELSE 'Low Value'
  END
);

WITH sales_analysis AS (
  SELECT
    sale_id,
    customer_id,
    sale_date,
    amount,
    product_category,
    CategorizeSale(amount) AS sale_segment,
    ROW_NUMBER() OVER(PARTITION BY customer_id ORDER BY sale_date) AS purchase_sequence,
    LAG(amount, 1, 0.0) OVER(PARTITION BY customer_id ORDER BY sale_date) AS previous_sale_amount,
    SUM(amount) OVER(
      PARTITION BY customer_id
      ORDER BY sale_date
      ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_spent
  FROM
    `lab05_dataset.ecommerce_sales`
)
SELECT
  customer_id,
  sale_date,
  amount,
  sale_segment,
  purchase_sequence,
  previous_sale_amount,
  (amount - previous_sale_amount) AS spend_difference,
  cumulative_spent
FROM
  sales_analysis
ORDER BY
  customer_id,
  purchase_sequence;
