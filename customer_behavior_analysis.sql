-- Query A: What should the stores keep in stock to avoid inventory shortages and 
-- stocking items that don't sell, based on what sells out the fastest during winter?

SELECT 
    item_purchased,
    COUNT(customer_id) AS total_sold
FROM customer_behavior
WHERE season = 'Winter'
GROUP BY item_purchased
ORDER BY total_sold DESC;

-- Query A Findings: The majority of the items that 
-- need to be kept in stock are those most worn during the season such as jackets, pants and sweaters.


-- Query B: What is the most popular method of payment amongst different demographics?

SELECT 
    CASE 
        WHEN age < 25 THEN 'Under 25'
        WHEN age BETWEEN 25 AND 40 THEN '25 to 40'
        WHEN age BETWEEN 41 AND 60 THEN '41 to 60'
        ELSE 'Over 60'
    END AS age_group,
    payment_method,
    COUNT(customer_id) AS total_users
FROM customer_behavior
GROUP BY age_group, payment_method
ORDER BY age_group ASC, total_users DESC;


-- Query B findings: Younger shoppers (Under 25) rely heavily on peer-to-peer apps and digital wallets, 
--whereas older demographics (Over 40) display a strict preference for traditional Credit and Debit cards.




--Query C: Which state has the most returning customers?

SELECT 
    location AS state,
    COUNT(customer_id) AS total_return_customers
FROM customer_behavior
WHERE previous_purchases > 0
GROUP BY location
ORDER BY total_return_customers DESC
LIMIT 5;

-- The state of Montana has the highest returning number of customers 
-- indicating that it is the state with the lowest customer churn.