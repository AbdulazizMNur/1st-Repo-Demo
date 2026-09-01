SELECT
    v.venue_name,
    v.location,
    v.capacity,
    COUNT(e.event_id) AS number_of_events,
    SUM(e.attendee_count) AS total_attendees,
    ROUND(AVG(CAST(e.attendee_count AS REAL) / v.capacity) * 100, 1)
        AS average_capacity_used_percent
FROM venue AS v
LEFT JOIN event AS e ON e.venue_id = v.venue_id
GROUP BY v.venue_id, v.venue_name, v.location, v.capacity
ORDER BY average_capacity_used_percent DESC;