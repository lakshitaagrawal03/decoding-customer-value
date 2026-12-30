-- Q1. Loyal vs discount-led buyers (compares both loyalty definitions)
SELECT 'A: long history' AS definition, loyal_a AS loyal, COUNT(*) AS customers,
       ROUND(AVG(purchase_amount_usd),2) AS avg_order,
       ROUND(100.0*AVG(discount_applied='Yes'),1) AS pct_discounted,
       ROUND(AVG(review_rating),2) AS avg_rating
FROM customers GROUP BY loyal_a
UNION ALL
SELECT 'B: history + frequency', loyal_b, COUNT(*),
       ROUND(AVG(purchase_amount_usd),2),
       ROUND(100.0*AVG(discount_applied='Yes'),1),
       ROUND(AVG(review_rating),2)
FROM customers GROUP BY loyal_b;

-- Q2. What separates high-value from low-value customers?
SELECT value_tier, COUNT(*) AS customers,
       ROUND(AVG(previous_purchases),1) AS avg_history,
       ROUND(AVG(purchase_amount_usd),1) AS avg_order,
       ROUND(AVG(age),1) AS avg_age,
       ROUND(100.0*AVG(discount_applied='Yes'),1) AS pct_discounted,
       ROUND(100.0*AVG(satisfied),1) AS pct_satisfied
FROM customers GROUP BY value_tier;

-- Q3. States in the top 25% for average order and bottom 25% for average dependency
WITH states AS (
    SELECT location, COUNT(*) AS customers,
           AVG(purchase_amount_usd) AS avg_order,
           AVG(dependency_score) AS avg_dependency
    FROM customers GROUP BY location
),
ranked AS (
    SELECT *,
           PERCENT_RANK() OVER (ORDER BY avg_order) AS spend_rank,
           PERCENT_RANK() OVER (ORDER BY avg_dependency) AS dependency_rank
    FROM states
)
SELECT location, customers, ROUND(avg_order,1) AS avg_order,
       ROUND(avg_dependency,3) AS avg_dependency
FROM ranked
WHERE spend_rank > 0.75 AND dependency_rank < 0.25
ORDER BY avg_order DESC;

-- Q4. How much revenue (latest orders) comes with a discount?
SELECT discount_applied, COUNT(*) AS customers, SUM(purchase_amount_usd) AS revenue,
       ROUND(100.0*SUM(purchase_amount_usd)/SUM(SUM(purchase_amount_usd)) OVER (),1) AS pct_revenue,
       ROUND(AVG(purchase_amount_usd),2) AS avg_order,
       ROUND(AVG(previous_purchases),1) AS avg_history
FROM customers GROUP BY discount_applied;

-- Q5. Categories and seasons: low- vs high-history customers
SELECT category, season, COUNT(*) AS customers,
       ROUND(100.0*AVG(previous_purchases<=13),1) AS pct_low_history,
       ROUND(100.0*AVG(loyal_a),1) AS pct_high_history
FROM customers GROUP BY category, season ORDER BY category, pct_high_history DESC;

-- Q6. Which habits go with high value?
SELECT frequency_of_purchases, subscription_status, COUNT(*) AS customers,
       ROUND(AVG(est_value)) AS avg_value,
       ROUND(100.0*AVG(value_tier='High'),1) AS pct_high_value
FROM customers GROUP BY frequency_of_purchases, subscription_status
ORDER BY pct_high_value DESC;

-- Q7. Demographics and promo segments
SELECT gender,
       CASE WHEN age < 30 THEN '18-29' WHEN age < 45 THEN '30-44'
            WHEN age < 60 THEN '45-59' ELSE '60+' END AS age_group,
       COUNT(*) AS customers, ROUND(AVG(est_value)) AS avg_value,
       ROUND(100.0*AVG(discount_applied='Yes'),1) AS pct_discounted
FROM customers GROUP BY gender, age_group ORDER BY avg_value DESC;

-- Q8. Ideal customer: what do High-value customers look like, next to everyone?
SELECT CASE WHEN value_tier='High' THEN 'High value' ELSE 'Others' END AS grp,
       ROUND(AVG(age),1) AS avg_age,
       ROUND(100.0*AVG(gender='Female'),1) AS pct_female,
       ROUND(100.0*AVG(subscription_status='Yes'),1) AS pct_subscribed,
       ROUND(100.0*AVG(payment_method='Credit Card'),1) AS pct_credit_card,
       ROUND(100.0*AVG(payment_method='PayPal'),1) AS pct_paypal,
       ROUND(100.0*AVG(category='Clothing'),1) AS pct_clothing,
       ROUND(AVG(review_rating),2) AS avg_rating
FROM customers GROUP BY grp;

-- Q9. Size of the discount test group
SELECT COUNT(*) AS customers,
       SUM(purchase_amount_usd) AS revenue,
       ROUND(100.0 * SUM(purchase_amount_usd) /
             (SELECT SUM(purchase_amount_usd) FROM customers), 1) AS pct_revenue
FROM customers
WHERE discount_applied = 'Yes'
  AND subscription_status = 'No'
  AND previous_purchases >= 38;