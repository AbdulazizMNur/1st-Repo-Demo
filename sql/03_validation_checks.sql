PRAGMA foreign_keys = ON;

-- Expected result: no rows.
PRAGMA foreign_key_check;

-- Expected result: no rows (possible venue double-bookings).
SELECT venue_id, event_date, start_time, COUNT(*) AS booking_count
FROM event
GROUP BY venue_id, event_date, start_time
HAVING COUNT(*) > 1;

-- Expected result: no rows (invoice totals that do not reconcile).
SELECT invoice_id, net_amount, vat_amount, gross_amount
FROM invoice
WHERE ROUND(net_amount + vat_amount, 2) <> ROUND(gross_amount, 2);

-- Expected result: no rows (event value differs from invoice gross value).
SELECT e.event_id, e.total_event_value, i.gross_amount
FROM event AS e
JOIN invoice AS i ON i.event_id = e.event_id
WHERE ROUND(e.total_event_value, 2) <> ROUND(i.gross_amount, 2);

-- Expected result: no rows (attendees above venue capacity).
SELECT e.event_id, e.attendee_count, v.capacity
FROM event AS e
JOIN venue AS v ON v.venue_id = e.venue_id
WHERE e.attendee_count > v.capacity;