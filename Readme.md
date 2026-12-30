# E-Commerce Sales Intelligence & Profitability Dashboard

An end-to-end Data Analytics portfolio project that transforms raw retail transaction data (`SampleSuperstore.csv`) into an interactive Power BI dashboard backed by Python data cleaning and PostgreSQL business queries. The goal is to uncover revenue drivers, detect margin leaks, and deliver data-backed pricing insights.

---

## Project Objectives
- Track overall business performance through core KPIs: **Total Sales**, **Total Profit**, **Profit Margin %**, **Total Quantity**, and **Average Discount %**.
- Compare sales and profitability across product categories (`Technology`, `Furniture`, `Office Supplies`) and sub-categories.
- Identify loss-making sub-categories and quantify how discount tiers affect profit margins.
- Analyze performance across geographic regions (`West`, `East`, `Central`, `South`) and customer segments (`Consumer`, `Corporate`, `Home Office`).
- Provide clear, actionable recommendations to improve net profitability.

---

## Dataset Overview
- **Source File:** `SampleSuperstore.csv`
- **Raw Records:** 9,994 rows × 13 columns
- **Cleaned Records:** 9,977 rows × 15 columns (**17 exact duplicates removed**)
- **Engineered Features:**
  - `profit_margin_pct`: Order-level margin calculated as `(profit / sales) * 100`
  - `discount_tier`: Categorized discount levels (`No Discount`, `Low/Medium (1-20%)`, `High (>20%)`)

> **Scope Note:** This version of the dataset does not include `Order Date`, `Customer ID`, or `Product Name` columns. Rather than fabricating data, the analysis focuses on sub-category performance, customer segments, regional trends, and discount impact.

---

## Tech Stack & Workflow
```text
Raw CSV (SampleSuperstore.csv)
   → Microsoft Excel (Initial Inspection & Formatting)
   → Python (Pandas, NumPy, SQLAlchemy — Cleaning, Feature Engineering & DB Load)
   → PostgreSQL (Structured Storage & 10 Business Queries)
   → Power BI & DAX (Interactive Dashboard & Dynamic KPIs)