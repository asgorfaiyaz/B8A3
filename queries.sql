-- Query 1, 
SELECT bookings.id as booking_id, users.name as attendee_name, events.id as event_id, events.title as event_title, bookings.tickets_booked, bookings.total_price, bookings.status 
FROM bookings
INNER JOIN users
ON bookings.attendee_id = users.id
INNER JOIN events
ON bookings.event_id = events.id
ORDER BY bookings.id ASC

-- Query 2, 
SELECT
    events.id as event_id,
    events.title,
    events.category
FROM events
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings
    WHERE bookings.event_id = events.id
)
ORDER BY events.id ASC;

-- Query 3, 
SELECT  events.id AS event_id, events.title, events.available_seats, events.price
FROM events
WHERE available_seats > 0 AND category = 'tech' AND date >= '2027-02-01 09:00:00+06'
ORDER BY date, event_id

-- Query 4.
select events.id as event_id, events.title, count(bookings.id) as confirmed_bookings, sum(bookings.tickets_booked) as tickets_sold, sum(bookings.total_price) as revenue
from bookings
join events on bookings.event_id = events.id
where bookings.status = 'confirmed'
group by events.id
having count(bookings.id) > 2
order by revenue desc, event_id