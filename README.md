# Olist Marketplace Sales Analysis

An end-to-end analytics project: raw, messy transactional data → a cleaned dataset → a modeled SQL layer → a Python analysis → Tableau charts, ending in business insights a stakeholder could act on.

**Tools:** Python (pandas, matplotlib, seaborn) · PostgreSQL · SQL · Tableau

## Business Problem

Olist is a Brazilian multi-seller e-commerce marketplace. This project analyzes ~99,000 real orders (Sept 2016 – Oct 2018) to answer:

> Where should the business focus attention to improve revenue and customer satisfaction?

The strongest finding: late delivery cuts average review scores nearly in half.

## Data

Real, anonymized e-commerce data from Olist covering ~99,000 orders across customers, products, sellers, payments, and reviews.

Source: [Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle). The raw CSVs are not included in this repo; download them from Kaggle into a `rawData/` folder to rerun the notebooks.

## Approach

1. **Clean in Python first** (`notebooks/01_data_cleaning.ipynb`). Fixed date types, bucketed 610 products with missing metadata as `unknown`, patched 2 missing category translations, and deduplicated geolocation records. Every cleaning decision is documented in the notebook.
2. **Model in SQL** (`sql_modeling/sql_modeling.sql`). Loaded the clean data into PostgreSQL and built a layered model (staging → intermediate → marts), so every business metric (valid revenue, delivery lateness, repeat customers) is defined once and reused downstream.
3. **Analyze the marts** (`notebooks/02_analysis.ipynb`). The headline numbers match the ones calculated independently in pandas during cleaning.
4. **Visualize in Tableau** (`tableau_data/dashboard.twb`). Monthly revenue for the top 5 categories, a revenue-by-state map, delivery vs. review score, and repeat customers, built from the mart exports in `tableau_data/`.

## Key Insights

- **Late delivery cuts the average review score nearly in half** (4.29 → 2.57 stars), a large and clear hit to customer satisfaction.
- **8.11% of delivered orders arrive late** (7,826 of 96,470), a real minority worth direct operational attention.
- **Revenue is heavily concentrated in São Paulo** (38.27% of total revenue), a real geographic dependency risk.
- **The top categories shift over time.** `health_beauty` and `watches_gifts` grew through 2018, while three other former top-5 categories declined, a pattern a simple "top categories" summary would hide.
- **Only 3.12% of customers are repeat buyers.** This looks like a retention problem at first, but it reflects Olist's structure as a multi-seller marketplace rather than a single brand, so repeat rate isn't the right success metric here.

## Repository Structure

```
notebooks/
  01_data_cleaning.ipynb   cleaning, EDA, load into PostgreSQL
  02_analysis.ipynb        analysis on the SQL marts, CSV export for Tableau
sql_modeling/
  sql_modeling.sql         staging, intermediate, and mart views
  Script-1.sql             row-count checks after loading
tableau_data/
  dashboard.twb            Tableau workbook (open in Tableau Desktop or Tableau Public)
  *.csv                    mart exports used by Tableau
```
