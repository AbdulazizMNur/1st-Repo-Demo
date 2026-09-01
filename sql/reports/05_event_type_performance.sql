SELECT
    et.event_type_name,
    COUNT(e.event_id) AS number_of_events,
    ROUND(SUM(e.total_event_value), 2) AS total_event_value,
    ROUND(AVG(e.attendee_count), 1) AS average_attendees,
    ROUND(AVG(ss.satisfaction_score), 1) AS average_satisfaction_score
FROM event_type AS et
LEFT JOIN event AS e ON e.event_type_id = et.event_type_id
LEFT JOIN satisfaction_survey AS ss ON ss.event_id = e.event_id
GROUP BY et.event_type_id, et.event_type_name
ORDER BY total_event_value DESC;