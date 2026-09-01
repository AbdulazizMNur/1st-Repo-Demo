SELECT
    strftime('%Y-%m', event_date) AS month,
    COUNT(*) AS number_of_events,
    ROUND(SUM(total_event_value), 2) AS total_event_value,
    ROUND(AVG(total_event_value), 2) AS average_event_value
FROM event
WHERE event_status = 'Completed'
GROUP BY strftime('%Y-%m', event_date)
ORDER BY month;