SELECT full_name,
       email,
       city,
       preferred_channel
FROM customers
WHERE state IN ('California', 'Texas')
  AND registration_date > '2023-01-01'
ORDER BY full_name;