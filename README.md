# Zepto Product Catalog Analysis

## Overview

This project analyzes a Zepto product catalog dataset using SQL and Python to uncover insights related to product assortment, pricing, discounts, inventory availability, and category performance.

The analysis focuses on identifying business-relevant patterns through exploratory data analysis (EDA) and translating query results into actionable insights.

## Dataset

The dataset contains 3,732 product records and 10 attributes, including:

* Product Name
* Category
* MRP
* Discounted Selling Price
* Discount Percentage
* Product Weight
* Available Quantity
* Stock Availability

## Tools Used

* PostgreSQL
* Python
* Pandas
* Matplotlib

## Project Structure

```text
data/
sql/
python-file/
reports/
README.md
requirements.txt
```

## Data Validation

The dataset was validated before analysis:

* No missing values
* No NULL values
* No invalid discount percentages
* No zero-weight products
* Monetary values converted from paise to rupees
* Zero-price records removed

## Key Insights

* Cooking Essentials contains the largest product assortment.
* Personal Care and Paan Corner have the highest average selling prices.
* Fruits & Vegetables offer the highest average discounts.
* Meats, Fish & Eggs provide the highest average savings per product.
* Biscuits have the highest out-of-stock percentage.
* Product weight and selling price show a moderate positive correlation (r = 0.47).
* Cooking Essentials and Munchies contribute the highest potential revenue.

## Visualization

A correlation analysis was performed to examine the relationship between product weight and selling price.

**Finding:** Product weight and selling price exhibit a moderate positive correlation (r = 0.47), indicating that heavier products generally cost more, although other factors also influence pricing.

## Files

* `sql/zepto_analysis.sql` – Complete SQL analysis.
* `python-file/correlation_analysis.py` – Correlation analysis and visualization.
* `reports/Zepto_Product_Catalog_EDA_Report` – Final project report.

## Conclusion

The analysis highlights how category assortment, pricing strategy, discounting behavior, and inventory availability shape the overall structure of Zepto's product catalog. The findings demonstrate practical SQL-based exploratory data analysis and business insight generation on a real-world retail dataset.
