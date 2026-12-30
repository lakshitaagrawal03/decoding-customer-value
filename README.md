# Decoding Customer Value: A SQL-Driven Retention Strategy

A customer analytics project focused on understanding purchasing behaviour, identifying high-value customers, and evaluating the role of promotional discounts in customer retention using Python, SQL, and Power BI.

## Project Overview

The objective of this project was to analyse customer purchasing patterns, understand how customer value varies across segments, and examine whether promotional discounts are associated with customer loyalty.

The analysis involved cleaning and preparing customer data, creating additional metrics for segmentation, writing SQL queries to investigate business questions, and developing a Power BI dashboard to present the findings. The results were then used to develop recommendations for improving customer retention.

## Tools & Technologies

- **Python:** Data cleaning and feature engineering
- **SQL (SQLite):** Data analysis and customer segmentation
- **Power BI:** Dashboard development and data visualisation

## Methodology

### 1. Data Cleaning and Preprocessing

- Standardised column names and consolidated purchase frequency categories.
- Handled missing product ratings using item-level median imputation.
- Identified redundant columns and removed them where applicable.
- Checked for missing values and duplicate customer IDs.

**File:** `clean_dataset.py`

### 2. Feature Engineering

Created additional metrics to support customer segmentation and analysis:

- **Estimated Customer Value:** Calculated using previous purchase count and current purchase amount.
- **Value Tiers:** Divided customers into low, medium, and high-value segments.
- **Discount Dependency Score:** Developed a heuristic score to estimate potential reliance on promotional discounts.
- **Customer Satisfaction:** Classified customers based on product ratings, excluding imputed ratings.
- **Loyalty Indicators:** Developed two alternative definitions of customer loyalty to compare the resulting customer segments.

**File:** `build_features.py`

### 3. SQL Analysis

Used SQL to investigate several aspects of customer behaviour and purchasing patterns:

- Compared two alternative definitions of customer loyalty.
- Analysed high-value and low-value customer segments.
- Examined revenue contribution from discounted purchases.
- Compared spending patterns between discounted and non-discounted purchases.
- Investigated purchasing patterns across product categories and seasons.
- Analysed the relationship between purchase frequency, subscriptions, and customer value.
- Explored demographic and geographic patterns.
- Identified characteristics of a potential high-value customer profile.
- Identified a customer group for a proposed discount-reduction experiment.

SQL techniques included CTEs, window functions, aggregations, subqueries, CASE statements, and UNION.

**File:** `queries.sql`

### 4. Power BI Dashboard

Developed an interactive dashboard to present the key findings and explore customer purchasing behaviour across different segments.

**File:** `customer analytics dashboard.pbix`

### 5. Retention Strategy

Based on the analysis, developed recommendations focused on:

- Prioritising existing high-value customers in retention initiatives.
- Evaluating the effectiveness of promotional discounts.
- Exploring potential geographic markets in selected states.
- Testing the impact of reducing discounts for a group of long-time, non-subscribed customers.
- Improving transaction-level data collection for more detailed future analysis.

**File:** `Retention playbook.docx`

## Key Findings

- Discounted purchases accounted for approximately **42.7% of total revenue**.
- The average purchase amount was approximately **$59.28 for discounted purchases**, compared with **$60.13 for non-discounted purchases**.
- The top third of customers accounted for approximately **63% of estimated customer value**.
- The analysis did not establish clear evidence that promotional discounts lead to greater customer loyalty.

## Limitations

- Estimated customer value is a proxy calculated using previous purchase count and current purchase amount, rather than actual historical customer lifetime value.
- The discount dependency score is a heuristic metric and does not directly measure how much a customer relies on discounts.
- Only one discount observation was available per customer, limiting the ability to assess discount dependency over repeated purchases.
- The absence of transaction dates restricted the analysis of purchasing behaviour over time.
- The findings are observational and cannot establish a causal relationship between discounts and customer loyalty.

## Running the Project

To reproduce the analysis:

1. Place the original dataset (`Dataset.csv`) in the project directory.
2. Run `clean_dataset.py` to clean and preprocess the data.
3. Run `build_features.py` to generate the engineered features and SQLite database.
4. Execute the queries in `queries.sql` using the generated database.

**Note:** The original dataset is not included in this repository.


## Project Files

| File | Description |
|---|---|
| `clean_dataset.py` | Data cleaning and preprocessing |
| `build_features.py` | Feature engineering |
| `Dataset_with_features.csv` | Processed dataset with engineered features |
| `queries.sql` | SQL analysis |
| `customer analytics dashboard.pbix` | Power BI dashboard |
| `Retention playbook.docx` | Customer retention recommendations |
| `Executive summary.docx` | Summary of findings and recommendations |

## Conclusion

This project provided an opportunity to apply Python, SQL, and Power BI to a customer analytics problem. It involved exploring customer value, comparing loyalty definitions, analysing promotional discount patterns, and translating the findings into potential retention strategies. The analysis also highlighted the importance of data availability and further experimentation when evaluating business decisions.
