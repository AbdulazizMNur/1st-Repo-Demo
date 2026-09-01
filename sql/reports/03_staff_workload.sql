SELECT
    s.first_name || ' ' || s.last_name AS staff_member,
    COUNT(esa.event_id) AS assigned_events,
    ROUND(SUM(esa.planned_hours), 1) AS planned_hours,
    ROUND(SUM(esa.actual_hours), 1) AS actual_hours
FROM staff AS s
LEFT JOIN event_staff_assignment AS esa ON esa.staff_id = s.staff_id
GROUP BY s.staff_id, staff_member
ORDER BY assigned_events DESC, planned_hours DESC;