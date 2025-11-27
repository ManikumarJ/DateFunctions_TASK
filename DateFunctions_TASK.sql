CREATE DATABASE eventdb;

USE eventdb;

CREATE TABLE events (
    id INT PRIMARY KEY,
    event_name VARCHAR(100),
    event_date DATE
);

INSERT INTO events (id, event_name, event_date) VALUES
(1, 'New Year Celebration', '2025-01-01'),
(2, 'Independence Day', '2025-08-15'),
(3, 'Christmas', '2025-12-25'),
(4, 'Friendship Day', '2025-08-03');

-- NOW() to display current date & time
SELECT NOW() AS current_date_time;

-- Format event_date using DATE_FORMAT()
SELECT event_name, DATE_FORMAT(event_date, '%d-%M-%Y') AS formatted_event_date FROM events;

-- Extract YEAR and MONTH from event_date
SELECT event_name, YEAR(event_date) AS event_year, MONTH(event_date) AS event_month FROM events;

-- CONCAT() to combine event_name and event_date
SELECT CONCAT(event_name, ' happens on ', event_date) AS event_details FROM events;
