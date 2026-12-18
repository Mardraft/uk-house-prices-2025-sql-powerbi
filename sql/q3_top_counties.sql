-- Q3: Which 10 counties have the highest median price? (min. 500 sales to avoid tiny samples)
SELECT
  county,
  COUNT(*) AS sales,
  ROUND(AVG(price)) AS avg_price,
  APPROX_QUANTILES(price, 2)[OFFSET(1)] AS median_price
FROM `semiotic-nation-353922.land_registry.sales_2025`
WHERE ppd_category = 'A'
GROUP BY county
HAVING COUNT(*) >= 500
ORDER BY median_price DESC
LIMIT 10;
