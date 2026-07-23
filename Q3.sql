USE retail_analytics;

SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_satisfaction_score,
    COUNT(*) AS total_tickets
FROM support_tickets
WHERE priority = 'High'
AND resolution_status = 'Resolved'
GROUP BY issue_category
HAVING COUNT(*) > 5;