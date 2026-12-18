-- Q1: How many market-price sales were there in 2025, and what was the average and median price?
SELECT
  COUNT(*) AS sales,
  ROUND(AVG(price)) AS avg_price,
  APPROX_QUANTILES(price, 2)[OFFSET(1)] AS median_price
FROM `semiotic-nation-353922.land_registry.sales_2025`
WHERE ppd_category = 'A';
