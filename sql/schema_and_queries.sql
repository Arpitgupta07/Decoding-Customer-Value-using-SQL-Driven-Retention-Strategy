CREATE DATABASE fashion_brand;
USE fashion_brand;
USE fashion_brand;

CREATE TABLE customers (
    customer_id          INT,
    age                  INT,
    gender               VARCHAR(10),
    item_purchased        VARCHAR(50),
    category             VARCHAR(20),
    purchase_amount      FLOAT,
    location             VARCHAR(50),
    size                 VARCHAR(5),
    color                VARCHAR(20),
    season               VARCHAR(10),
    review_rating        FLOAT,
    subscription_status  VARCHAR(5),
    shipping_type        VARCHAR(20),
    discount_applied     VARCHAR(5),
    previous_purchases   INT,
    payment_method       VARCHAR(20),
    frequency_of_purchases VARCHAR(20),
    promo_dependency     INT,
    frequency_score      INT,
    value_tier           VARCHAR(10),
    satisfaction_flag    INT,
    purchase_history_tier VARCHAR(10),
    loyal_defA           INT,
    loyal_defB           INT
);

SELECT COUNT(*) as total_rows FROM customers;

-- Check first 5 rows 
SELECT * FROM customers LIMIT 5;

-- Check our engineered columns exist
SELECT 
    customer_id,
    promo_dependency,
    frequency_score,
    value_tier,
    satisfaction_flag,
    purchase_history_tier,
    loyal_defA,
    loyal_defB
FROM customers
LIMIT 5;
-- ============================================================
-- QUERY 1: Loyal vs Discount-Dependent Customers
-- ============================================================

USE fashion_brand;

SELECT
    -- Create a readable segment label
    CASE
        WHEN loyal_defB = 1                          
            THEN '1. Truly Loyal'
        WHEN loyal_defA = 1 AND loyal_defB = 0       
            THEN '2. Moderately Loyal'
        WHEN promo_dependency = 1 
             AND purchase_history_tier = 'High'      
            THEN '3. Discount Veteran'
        WHEN promo_dependency = 1 
             AND purchase_history_tier = 'Low'       
            THEN '4. Discount Hunter'
        ELSE 
            '5. Casual Buyer'
    END AS customer_segment,

    COUNT(*)                            AS total_customers,
    ROUND(AVG(purchase_amount), 2)      AS avg_spend,
    ROUND(AVG(previous_purchases), 1)   AS avg_purchase_history,
    ROUND(AVG(review_rating), 2)        AS avg_satisfaction,
    SUM(promo_dependency)               AS uses_discount,
    ROUND(AVG(frequency_score), 2)      AS avg_frequency_score

FROM customers

GROUP BY customer_segment
ORDER BY customer_segment;
-- ============================================================
-- QUERY 2: Behavioral Patterns by Value and Purchase Tier
-- ============================================================

SELECT
    value_tier,
    purchase_history_tier,
    COUNT(*)                                        AS total_customers,
    ROUND(AVG(purchase_amount), 2)                  AS avg_spend,
    ROUND(AVG(frequency_score), 2)                  AS avg_frequency,
    ROUND(AVG(review_rating), 2)                    AS avg_rating,

    -- What % of this group uses discounts?
    ROUND(SUM(promo_dependency) * 100.0 
          / COUNT(*), 1)                            AS discount_pct,

    -- What % of this group is satisfied?
    ROUND(SUM(satisfaction_flag) * 100.0 
          / COUNT(*), 1)                            AS satisfaction_pct

FROM customers

GROUP BY value_tier, purchase_history_tier

ORDER BY avg_spend DESC;
-- ============================================================
-- QUERY 3: Geographic Opportunity Analysis
-- ============================================================

SELECT
    location,
    COUNT(*)                                        AS total_customers,
    ROUND(AVG(purchase_amount), 2)                  AS avg_spend,

    -- Discount dependency rate for this location
    ROUND(SUM(promo_dependency) * 100.0 
          / COUNT(*), 1)                            AS discount_pct,

    -- Satisfaction rate
    ROUND(SUM(satisfaction_flag) * 100.0 
          / COUNT(*), 1)                            AS satisfaction_pct,

    -- Tag each location based on spend and discount behavior
    CASE
        WHEN AVG(purchase_amount) > 60 
             AND SUM(promo_dependency) * 100.0 
                 / COUNT(*) < 40               
            THEN 'High Opportunity'
        WHEN AVG(purchase_amount) > 60 
             AND SUM(promo_dependency) * 100.0 
                 / COUNT(*) >= 40              
            THEN 'High Spend but Discount Driven'
        WHEN AVG(purchase_amount) <= 60 
             AND SUM(promo_dependency) * 100.0 
                 / COUNT(*) < 40               
            THEN 'Organic but Low Spend'
        ELSE 
            'Low Priority'
    END AS geo_segment

FROM customers

GROUP BY location

-- highest opportunity locations first
ORDER BY avg_spend DESC, discount_pct ASC

LIMIT 20;
-- ============================================================
-- QUERY 4: Promo Strategy — Who Needs Discounts vs Who Doesn't
-- ============================================================

SELECT
    category,
    discount_applied,
    COUNT(*)                            AS total_customers,
    ROUND(AVG(purchase_amount), 2)      AS avg_spend,
    ROUND(AVG(previous_purchases), 1)   AS avg_purchase_history,
    ROUND(AVG(review_rating), 2)        AS avg_rating,
    ROUND(AVG(frequency_score), 2)      AS avg_frequency

FROM customers

GROUP BY category, discount_applied
ORDER BY category, discount_applied;
-- ============================================================
-- QUERY 5: Ideal Customer Profile
-- ============================================================

SELECT
    -- Demographics
    ROUND(AVG(age), 1)                              AS avg_age,
    gender,
    
    -- Behavior
    ROUND(AVG(purchase_amount), 2)                  AS avg_spend,
    ROUND(AVG(previous_purchases), 1)               AS avg_purchase_history,
    ROUND(AVG(frequency_score), 2)                  AS avg_frequency,
    ROUND(AVG(review_rating), 2)                    AS avg_rating,

    -- Most common attributes
    subscription_status,
    payment_method,

    -- Size of this profile group
    COUNT(*)                                        AS total_customers,

    -- What % are truly loyal
    ROUND(SUM(loyal_defB) * 100.0 
          / COUNT(*), 1)                            AS truly_loyal_pct

FROM customers

-- Focus only on high value customers
WHERE value_tier = 'High'
  AND purchase_history_tier = 'High'

GROUP BY gender, subscription_status, payment_method

ORDER BY avg_spend DESC, truly_loyal_pct DESC

LIMIT 10;
