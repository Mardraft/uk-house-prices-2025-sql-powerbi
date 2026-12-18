-- Q2: How did sales volume and prices change month by month?
SELECT
  DATE_TRUNC(date_of_transfer, MONTH) AS month,
  COUNT(*) AS sales,
  ROUND(AVG(price)) AS avg_price,
  APPROX_QUANTILES(price, 2)[OFFSET(1)] AS median_price
FROM `semiotic-nation-353922.land_registry.sales_2025`
WHERE ppd_category = 'A'
GROUP BY month
ORDER BY month;
