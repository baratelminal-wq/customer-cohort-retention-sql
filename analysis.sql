Step 1: Build a clean, typed table for analysis

CREATE TABLE retail_clean AS
SELECT
    invoice_no,
    stock_code,
    description,
    quantity,
    TO_TIMESTAMP(invoice_date, 'DD/MM/YYYY HH24:MI') AS invoice_date,
    unit_price,
    customer_id::INT AS customer_id,
    country,
    quantity * unit_price AS total_amount
FROM retail_raw
WHERE customer_id IS NOT NULL AND customer_id <> ''   -- drop rows with no customer
  AND invoice_no NOT LIKE 'C%'                          -- drop cancelled orders
  AND quantity > 0
  AND unit_price > 0;

 Step 2: Sanity check

  SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT customer_id) AS unique_customers,
       MIN(invoice_date) AS earliest, MAX(invoice_date) AS latest
FROM retail_clean;

Step 3: Cohort retention analysis (using my actual column names)

WITH first_purchase AS (
    SELECT customer_id, DATE_TRUNC('month', MIN(invoice_date)) AS cohort_month
    FROM retail_clean
    GROUP BY customer_id
),
monthly_activity AS (
    SELECT customer_id, DATE_TRUNC('month', invoice_date) AS activity_month
    FROM retail_clean
    GROUP BY customer_id, DATE_TRUNC('month', invoice_date)
),
cohort_size AS (
    SELECT cohort_month, COUNT(DISTINCT customer_id) AS total_customers
    FROM first_purchase
    GROUP BY cohort_month
)
SELECT f.cohort_month,
       EXTRACT(YEAR FROM AGE(m.activity_month, f.cohort_month)) * 12 +
       EXTRACT(MONTH FROM AGE(m.activity_month, f.cohort_month)) AS month_number,
       COUNT(DISTINCT m.customer_id) AS active_customers,
       cs.total_customers,
       ROUND(COUNT(DISTINCT m.customer_id)::NUMERIC / cs.total_customers * 100, 2) AS retention_rate
FROM monthly_activity m
JOIN first_purchase f ON m.customer_id = f.customer_id
JOIN cohort_size cs ON f.cohort_month = cs.cohort_month
GROUP BY f.cohort_month, month_number, cs.total_customers
ORDER BY f.cohort_month, month_number;

Step 4: RFM (loyalty factors)

SELECT customer_id,
       (DATE '2011-12-10' - MAX(invoice_date)::date) AS recency_days,
       COUNT(DISTINCT invoice_no) AS frequency,
       ROUND(SUM(total_amount), 2) AS monetary
FROM retail_clean
GROUP BY customer_id
ORDER BY monetary DESC;