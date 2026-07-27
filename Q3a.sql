SELECT
    issue_category,
    ROUND(AVG(resolution_time_hours), 2) AS avg_resolution_time,
    ROUND(AVG(customer_satisfaction_score), 2) AS avg_customer_satisfaction
FROM support_tickets
WHERE priority = 'High'
  AND ticket_status = 'Closed'
GROUP BY issue_category;