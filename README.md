# E-commerce Sales Analytics

Sales analysis of an online store: SQL (Google BigQuery), Python and an interactive Tableau Public dashboard.

## Dashboard

[Sales Analytics Dashboard on Tableau Public](https://public.tableau.com/app/profile/yurii.chornomydz/viz/SalesAnalyticsDashboard_17960786956440/SalesDynamics)

## Tools

- SQL (Google BigQuery)
- Python: pandas, scipy, statsmodels, matplotlib, seaborn
- Tableau Public

## Dataset

Online store data from the DA dataset, 92 days (01.11.2020 - 31.01.2021). Orders are recorded only until 27.01.2021, so sales, orders, conversion and correlations are analysed on the 88-day sales subset, while session-only metrics use the full dataset.

## Project structure

1. Connecting to BigQuery
2. Building the dataset (SQL query in Python)
3. Dataset description
4. Answers to questions and own insights
5. Sales dynamics analysis
6. Pivot tables
7. Statistical analysis of relationships
8. Statistical analysis of differences between groups
9. Tableau Public dashboard
10. Conclusions

    ## Key findings

- **Geography:** the Americas generate 55.3% of sales (USA alone 43.6%); the top 5 countries account for 65.2%.
- **Product mix:** three categories (sofas & armchairs, chairs, beds) make up about 61% of sales. The category structure is the same in the USA and the rest of the world (chi-square p = 0.622).
- **Orders vs revenue:** sofas & armchairs are 12.8% of orders but 26.2% of sales (avg price $1,950), while bookcases lead in orders (22.8%) but bring only 11.4% of sales (avg price $477).
- **Traffic quality is the same everywhere:** session-to-order conversion is about 10% and average order value about $950 across channels, devices and continents. Sales differences come from traffic volume, not visitor quality.
- **Weekly cycle:** weekends have about 30% lower sales, driven by about 29% fewer sessions. Revenue per session is the same on weekdays and weekends.
- **Sales vs sessions:** strong correlation (Spearman rho = 0.904), so traffic volume is the main driver of sales.

## Recommendations

- Focus on growing traffic volume: session quality is already uniform across groups.
- Support high-ticket categories (sofas, chairs, beds) in the assortment and ads.
- Use weekends for promotions or tests rather than large campaigns.
- Review the email confirmation process: 28.3% of registered users have not confirmed their email.

## Limitations

- Only three months of data, so seasonality cannot be assessed.
- Orders are recorded only until 27.01.2021.
- No ad spend data, so channel ROI cannot be compared.
- Correlation does not prove causation.
