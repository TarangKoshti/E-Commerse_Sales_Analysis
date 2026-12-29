-- Q1. What are the overall business KPIs?
-- (Total Sales, Total Profit, Total Quantity, Average Discount & Profit Margin)
SELECT 
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND(AVG(discount)::numeric * 100, 2) AS avg_discount_pct,
    ROUND((SUM(profit) / SUM(sales))::numeric * 100, 2) AS overall_profit_margin_pct
FROM superstore;

-- Q2. What is the Category-wise Sales, Profit, and Profit Margin?
SELECT 
    category,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND((SUM(profit) / SUM(sales))::numeric * 100, 2) AS profit_margin_pct
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;

-- Q3. What is the Region-wise Sales and Profit performance?
SELECT 
    region,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales))::numeric * 100, 2) AS profit_margin_pct
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- Q4. Which are the Top 10 best-selling Sub-Categories by Sales?
SELECT 
    sub_category,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY sub_category
ORDER BY total_sales DESC
LIMIT 10;

-- Q5. Which Sub-Categories are generating a net loss (negative profit)?
SELECT 
    sub_category,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    ROUND(AVG(discount)::numeric * 100, 2) AS avg_discount_pct
FROM superstore
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

-- Q6. How do Customer Segments compare in Sales, Profit, and Quantity?
SELECT 
    segment,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    SUM(quantity) AS total_quantity,
    ROUND((SUM(profit) / SUM(sales))::numeric * 100, 2) AS profit_margin_pct
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;

-- Q7. How does Discount affect Profitability?
WITH discount_groups AS (
    SELECT 
        CASE 
            WHEN discount = 0 THEN 'No Discount'
            WHEN discount <= 0.20 THEN 'Low/Medium (1-20%)'
            ELSE 'High (>20%)'
        END AS discount_tier,
        sales,
        profit
    FROM superstore
)
SELECT 
    discount_tier,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales))::numeric * 100, 2) AS profit_margin_pct
FROM discount_groups
GROUP BY discount_tier
ORDER BY profit_margin_pct DESC;

-- Q8. What are the Top 3 Sub-Categories by Sales within each Category?

WITH ranked_items AS (
    SELECT 
        category,
        sub_category,
        ROUND(SUM(sales)::numeric, 2) AS total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY category 
            ORDER BY SUM(sales) DESC
        ) AS item_rank
    FROM superstore
    GROUP BY category, sub_category
)
SELECT 
    item_rank,
    category,
    sub_category,
    total_sales
FROM ranked_items
WHERE item_rank <= 3
ORDER BY category, item_rank;

-- Q9. Which Shipping Mode is most used and generates the most profit?
SELECT 
    ship_mode,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore
GROUP BY ship_mode
ORDER BY total_profit DESC;


-- Q10. Which are the Top 5 States by Total Sales?
SELECT 
    state,
    ROUND(SUM(sales)::numeric, 2) AS total_sales,
    ROUND(SUM(profit)::numeric, 2) AS total_profit
FROM superstore
GROUP BY state
ORDER BY total_sales DESC
LIMIT 5;