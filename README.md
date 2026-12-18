# UK house prices 2025 – SQL analysis (BigQuery)

Analysis of every residential property sale in England and Wales registered by HM Land Registry for 2025 (1,004,363 transactions), using SQL in Google BigQuery. Visual report in Power BI.

![Power BI report: UK house prices 2025](report.png)

## Data and preparation

- **Source:** HM Land Registry Price Paid Data, yearly file 2025 (`pp-2025.csv`, 129 MB, no header row).
- **Preparation (Python):** added column names, kept 10 analysis columns (price, date, postcode, property type, new build, tenure, town, district, county, PPD category), removed transaction IDs and full street addresses. Result: 71 MB, under BigQuery's 100 MB browser-upload limit.
- **Loading:** BigQuery sandbox, dataset `land_registry`, table `sales_2025`, region `europe-west2` (London), schema auto-detected.
- **Filter:** all queries use `ppd_category = 'A'` (standard market-price sales). Category B (e.g. repossessions, buy-to-let, transfers to companies) is excluded because it distorts prices.

## Key findings

| # | Question | Result |
|---|----------|--------|
| 1 | Market overview | **831,521** market-price sales; average price **£373,075**, median about **£300,000** |
| 2 | Monthly trend | March 2025 had **123,861** sales, almost twice a typical month; April dropped to **34,052** |
| 3 | Most expensive counties | Windsor and Maidenhead (median ~£545k), Greater London (~£525k), Surrey (~£515k) top the list |
| 4 | New build vs existing | New builds: **60,857** sales (7%), median **£360,000** vs **£290,000** for existing homes (~24% higher) |
| 5 | West Midlands vs rest | West Midlands median **£240,000** vs **£300,000** for the rest of England & Wales (~20% lower) |

### Notes on interpretation

- **Median over average.** A small number of very expensive sales (especially in London) pull the average up, so the median is the main measure.
- **March spike.** The March peak and April drop line up with the stamp duty changes in England from 1 April 2025, when buyers rushed to complete before the higher rates. The timing matches, but the data alone does not prove the cause.
- **Small samples.** Without a minimum number of sales, the Isles of Scilly (19 sales) ranked 2nd. Q3 uses `HAVING COUNT(*) >= 500` to remove such cases.
- **New builds.** Part of the 24% premium may come from location and property type (new homes are built in different areas and mixes), not only from being new.
- **"West Midlands" here is the metropolitan county** (Birmingham, Coventry, Wolverhampton, Walsall, Dudley, Sandwell, Solihull), not the wider West Midlands region.
- **Approximate medians.** BigQuery's `APPROX_QUANTILES` returns approximate medians; values can differ slightly from exact medians.
- **Recent months.** Late registrations can still be added to the most recent months of the dataset, so late-2025 figures may change slightly.

## Power BI report

- **Connection:** Power BI Desktop connected directly to the BigQuery table (Google BigQuery connector, Import mode).
- **Filter:** report-level filter on `ppd_category = A`.
- **DAX measures:** `Sales = COUNTROWS(sales_2025)`, `Median price = MEDIAN(sales_2025[price])`, `Median price (500+) = IF([Sales] >= 500, [Median price])` for the Top 10 ranking, plus `FORMAT(..., "en-GB")` measures for UK number and £ formatting.
- **Calculated columns:** `Home type` (New build / Existing), `Month` and `Month number` (English month names, sorted by month number).
- **Visuals:** KPI cards, monthly sales line chart, Top 10 counties bar chart (Top N filter), new build vs existing table.
- File: [`land-registry-analysis.pbix`](land-registry-analysis.pbix)

## Skills used

SQL: `SELECT`, `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT`, aggregate functions (`COUNT`, `AVG`, `ROUND`, `APPROX_QUANTILES`), date functions (`DATE_TRUNC`), conditional logic (`CASE WHEN`). All queries are in the [`sql/`](sql/) folder.

DAX: measures, calculated columns, `COUNTROWS`, `MEDIAN`, `IF`, `FORMAT`, Top N filtering.

## Tools

Google BigQuery (sandbox) · SQL · Python (data preparation) · Power BI Desktop

## Data licence

Contains HM Land Registry data © Crown copyright and database right 2025. This data is licensed under the Open Government Licence v3.0.
