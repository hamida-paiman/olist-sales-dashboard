### Olist Sales Performance Dashboard

An end-to-end analytics project — from raw, messy transactional data to a cleaned dataset, a modeled SQL layer, 
a Python analysis, an interactive Tableau dashboard, and a set of business insights a stakeholder could act on.

### Business Problem

Olist is a Brazilian multi-seller e-commerce marketplace. This project analyzes ~99,000 real orders 
(Sept 2016 – Oct 2018) to answer: where should the business focus attention to improve revenue and customer satisfaction? 
The strongest finding — that late delivery cuts average review scores nearly in half — turned out to be a bigger lever than 
any product or pricing factor examined.

### Data

Real, anonymized e-commerce data from Olist (Brazil), covering ~99,000 orders across customers, products, sellers, payments, 
and reviews. Source: Brazilian E-Commerce Public Dataset by Olist, Kaggle

#### Approach
Cleaned the raw data in Python first, before it ever touched a database — handling malformed CSV rows, missing product metadata, 
incomplete category translations, and duplicate geolocation records. Every cleaning decision is documented inline in the notebook.
Loaded the clean data into PostgreSQL, then built a layered SQL model (staging → intermediate → marts) so every business metric (valid revenue,
delivery lateness, repeat customers) is defined exactly once and reused everywhere downstream — rather than recalculated ad hoc in every query.
Analyzed the marts in a second Python notebook, validating every SQL-layer number against the original pandas calculations, and surfacing the 
findings that became the final insights.
Built an interactive Tableau dashboard on top of the same marts: monthly revenue by category, a revenue-by-state map, and the delivery-vs-satisfaction 
relationship as a standalone chart.
Wrote up the findings as a short business insights brief — see insights.md.

#### Key Insights
Late delivery cuts average review score nearly in half (4.29 → 2.57 stars) — the single strongest lever on customer satisfaction found in this analysis, 
larger than any category or price effect.
8.11% of orders arrive later than the estimated delivery date — a real, non-trivial minority worth direct operational attention.
Revenue is heavily concentrated in São Paulo (38.27% of total revenue) — a real geographic dependency risk.
The top-performing categories shift over time — health_beauty and watches_gifts grew through 2018 while three other former top-5 categories declined, 
a pattern invisible in a simple "top categories" summary.
Only 3.12% of customers are repeat buyers — initially looks like a retention problem, but reflects Olist's structure as a multi-seller marketplace 
rather than a single brand; repeat rate isn't the right success metric here.
