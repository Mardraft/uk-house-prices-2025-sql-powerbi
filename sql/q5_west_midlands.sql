-- Q5: How does the West Midlands (metropolitan county) compare with the rest of England & Wales?
SELECT
  CASE WHEN county = 'WEST MIDLANDS' THEN 'West Midlands'
       ELSE 'Rest of England & Wales' END AS area,
  COUNT(*) AS sales,
  ROUND(AVG(price)) AS avg_price,
  APPROX_QUANTILES(price, 2)[OFFSET(1)] AS median_price
FROM `semiotic-nation-353922.land_registry.sales_2025`
WHERE ppd_category = 'A'
GROUP BY area;
