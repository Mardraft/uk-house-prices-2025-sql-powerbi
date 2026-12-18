-- Q4: How do new-build prices compare with existing homes?
SELECT
  new_build,
  COUNT(*) AS sales,
  ROUND(AVG(price)) AS avg_price,
  APPROX_QUANTILES(price, 2)[OFFSET(1)] AS median_price
FROM `semiotic-nation-353922.land_registry.sales_2025`
WHERE ppd_category = 'A'
GROUP BY new_build;
