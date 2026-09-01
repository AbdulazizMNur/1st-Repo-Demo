SELECT
    c.client_name,
    ci.industry_name,
    COUNT(e.event_id) AS total_events,
    ROUND(SUM(e.total_event_value), 2) AS total_event_value,
    ROUND(AVG(ss.satisfaction_score), 1) AS average_satisfaction_score
FROM client AS c
JOIN client_industry AS ci ON ci.industry_id = c.industry_id
LEFT JOIN event AS e ON e.client_id = c.client_id
LEFT JOIN satisfaction_survey AS ss ON ss.event_id = e.event_id
GROUP BY c.client_id, c.client_name, ci.industry_name
ORDER BY total_event_value DESC;