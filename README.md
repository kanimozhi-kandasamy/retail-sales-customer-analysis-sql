# Retail Sales and Customer Analysis Using SQL

## Project Overview

This project analyzes online retail transaction data to identify sales trends, product performance, international market contribution, and customer segments.

The analysis uses Python for data preparation and visualization, and SQLite SQL for business analysis queries.

## Business Questions

- How did sales change month by month?
- Which products generated the most revenue?
- Which countries contributed the most sales?
- Who are the highest-value customers?
- How can customers be segmented using recency, frequency, and monetary value?

## Dataset

Source: [UCI Machine Learning Repository — Online Retail](https://archive.ics.uci.edu/dataset/352/online+retail)

The original dataset contains 541,909 transactions from December 2010 to December 2011.

## Data Cleaning

The analysis prepared a clean transaction table by:

- Removing cancelled invoices
- Keeping positive quantities and unit prices only
- Removing records with missing product descriptions or customer IDs
- Creating a `SalesAmount` field: `Quantity × UnitPrice`
- Trimming product-description text

### Cleaned Dataset Summary

| Metric | Result |
|---|---:|
| Clean transactions | 397,884 |
| Unique invoices | 18,532 |
| Unique customers | 4,338 |
| Total completed sales | £8.91M |

## Tools Used

- Python
- Pandas
- SQLite / SQL
- Matplotlib
- Seaborn
- Google Colab
- GitHub

## Key Findings

- Total completed sales were **£8.91M**.
- Monthly sales increased strongly from September through November 2011, with November reaching approximately **£1.16M**.
- The United Kingdom was the dominant market, contributing approximately **£7.31M** in sales.
- The Netherlands and EIRE were the two strongest international markets by sales.
- The **Champions** customer segment contained 804 customers and generated approximately **£5.09M** in sales.
- Some high-revenue entries represent bulk or operational transactions, such as `PAPER CRAFT, LITTLE BIRDIE`, `POSTAGE`, and `Manual`; these should be interpreted carefully.

## Visualizations

### Monthly Sales Trend

![Monthly Sales Trend](monthly_sales_trend.png)

### Sales Contribution by Customer Segment

![Customer Segment Sales](customer_segment_sales.png)

### Top International Markets by Sales

![International Sales](international_sales_by_country.png)

## Repository Contents

| File | Description |
|---|---|
| `retail_sales_customer_analysis_sql.ipynb` | Full analysis notebook with cleaning, SQL queries, findings, and visualizations |
| `retail_analysis.sql` | SQLite SQL queries used for sales, product, country, customer, and RFM analysis |
| `monthly_sales_trend.png` | Monthly sales visualization |
| `customer_segment_sales.png` | Customer-segment sales visualization |
| `international_sales_by_country.png` | International-market sales visualization |

## Notes and Limitations

- December 2011 contains data only through December 9, so it is excluded from the monthly trend comparison.
- The original Excel dataset is not included in this repository.
- This is an independent portfolio project created for learning and demonstration.
