-- Question 1(a) [Easy]: California/Texas waale customers jinki registration Jan 1, 2023 ke baad hui hai
SELECT 
    full_name, 
    email, 
    city, 
    preferred_channel
FROM 
    customers
WHERE 
    state IN ('California', 'Texas')
    AND registration_date > '2023-01-01'
ORDER BY 
    full_name ASC;

-- Question 1(b) [Intermediate]: Online store me $1000 se zyadah spend karne waale high-value customers
SELECT 
    c.customer_id,
    c.full_name,
    c.email,
    ROUND(SUM(t.total_amount), 2) AS total_spent,
    COUNT(t.transaction_id) AS total_transactions
FROM 
    customers c
JOIN 
    transactions t ON c.customer_id = t.customer_id
WHERE 
    t.store_location = 'Online'
GROUP BY 
    c.customer_id, c.full_name, c.email
HAVING 
    COUNT(t.transaction_id) >= 3
    AND SUM(t.total_amount) > 1000
ORDER BY 
    total_spent DESC;