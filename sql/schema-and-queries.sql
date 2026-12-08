--LAB1A
-- Lab 1 Part 1 submission
-- CI test
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    email TEXT NOT NULL,
    password TEXT NOT NULL,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE status (
    id SERIAL PRIMARY KEY,
    description TEXT NOT NULL,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE inventory (
    id SERIAL PRIMARY KEY,
    status_id INTEGER REFERENCES status(id),
    description TEXT NOT NULL,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE transactions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    inventory_id INTEGER REFERENCES inventory(id),
    checkout_time TIMESTAMP NOT NULL,
    scheduled_checkin_time TIMESTAMP,
    actual_checkin_time TIMESTAMP,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

INSERT INTO users (first_name, last_name, email, password, created_at, updated_at)
VALUES
('James', 'Smith', 'james@example.com', 'pass1', '2020-07-01 10:00', '2020-07-01 10:00'),
('Maria', 'Jones', 'maria@example.com', 'pass2', '2020-07-02 11:00', '2020-07-02 11:00'),
('David', 'Brown', 'david@example.com', 'pass3', '2020-07-03 12:00', '2020-07-03 12:00'),
('Sarah', 'Davis', 'sarah@example.com', 'pass4', '2020-07-04 13:00', '2020-07-04 13:00'),
('Michael', 'Wilson', 'michael@example.com', 'pass5', '2020-07-05 14:00', '2020-07-05 14:00');

INSERT INTO status (description, created_at, updated_at)
VALUES
('Available', '2020-07-01 09:00', '2020-07-01 09:00'),
('Checked Out', '2020-07-01 09:00', '2020-07-01 09:00'),
('Overdue', '2020-07-01 09:00', '2020-07-01 09:00'),
('Unavailable', '2020-07-01 09:00', '2020-07-01 09:00'),
('Under Repair', '2020-07-01 09:00', '2020-07-01 09:00');

INSERT INTO inventory (status_id, description, created_at, updated_at)
VALUES
(1, 'Laptop1', '2020-07-10 09:00', '2020-07-10 09:00'),
(1, 'Laptop2', '2020-07-10 09:00', '2020-07-10 09:00'),
(1, 'Webcam1', '2020-07-10 09:00', '2020-07-10 09:00'),
(1, 'TV1', '2020-07-10 09:00', '2020-07-10 09:00'),
(1, 'Microphone1', '2020-07-10 09:00', '2020-07-10 09:00');

INSERT INTO transactions
(user_id, inventory_id, checkout_time, scheduled_checkin_time, actual_checkin_time, created_at, updated_at)
VALUES
(1, 1, '2020-07-25 10:00', '2020-08-02 10:00', NULL, '2020-07-25 10:00', '2020-07-25 10:00'),
(1, 2, '2020-07-26 11:00', '2020-08-05 11:00', NULL, '2020-07-26 11:00', '2020-07-26 11:00'),
(2, 3, '2020-07-27 12:00', '2020-07-30 12:00', NULL, '2020-07-27 12:00', '2020-07-27 12:00');

UPDATE inventory
SET status_id = 2,
    updated_at = '2020-07-27 12:30'
WHERE id IN (1, 2, 3);

ALTER TABLE users
ADD COLUMN signed_agreement BOOLEAN DEFAULT FALSE;

SELECT inventory.description, transactions.scheduled_checkin_time
FROM inventory
JOIN transactions
ON inventory.id = transactions.inventory_id
WHERE inventory.status_id = 2
ORDER BY transactions.scheduled_checkin_time DESC;

SELECT inventory.description, transactions.scheduled_checkin_time
FROM inventory
JOIN transactions
ON inventory.id = transactions.inventory_id
WHERE transactions.scheduled_checkin_time > '2020-07-31 23:59:59';

SELECT COUNT(*)
FROM transactions
JOIN inventory
ON transactions.inventory_id = inventory.id
WHERE transactions.user_id = 1
AND inventory.status_id = 2;


--LAB1B
-- LAB 1 PART 2
-- Insert 20 additional transactions.
-- Three transactions are returned late.
-- Five transactions have checkout times after September 3, 2026.

INSERT INTO transactions
(user_id, inventory_id, checkout_time, scheduled_checkin_time, actual_checkin_time, created_at, updated_at)
VALUES
(1, 1, '2026-08-01 09:00:00', '2026-08-03 09:00:00', '2026-08-03 08:30:00', '2026-08-01 09:00:00', '2026-08-03 08:30:00'),
(1, 2, '2026-08-02 10:00:00', '2026-08-04 10:00:00', '2026-08-04 09:45:00', '2026-08-02 10:00:00', '2026-08-04 09:45:00'),
(2, 3, '2026-08-03 11:00:00', '2026-08-05 11:00:00', '2026-08-05 10:30:00', '2026-08-03 11:00:00', '2026-08-05 10:30:00'),
(2, 4, '2026-08-04 12:00:00', '2026-08-06 12:00:00', '2026-08-06 11:50:00', '2026-08-04 12:00:00', '2026-08-06 11:50:00'),
(3, 5, '2026-08-05 13:00:00', '2026-08-07 13:00:00', '2026-08-07 12:40:00', '2026-08-05 13:00:00', '2026-08-07 12:40:00'),

(3, 1, '2026-08-06 09:00:00', '2026-08-08 09:00:00', '2026-08-09 09:00:00', '2026-08-06 09:00:00', '2026-08-09 09:00:00'),
(4, 2, '2026-08-07 10:00:00', '2026-08-09 10:00:00', '2026-08-10 10:00:00', '2026-08-07 10:00:00', '2026-08-10 10:00:00'),
(5, 3, '2026-08-08 11:00:00', '2026-08-10 11:00:00', '2026-08-11 11:00:00', '2026-08-08 11:00:00', '2026-08-11 11:00:00'),

(1, 4, '2026-08-09 12:00:00', '2026-08-11 12:00:00', '2026-08-11 11:30:00', '2026-08-09 12:00:00', '2026-08-11 11:30:00'),
(2, 5, '2026-08-10 13:00:00', '2026-08-12 13:00:00', '2026-08-12 12:20:00', '2026-08-10 13:00:00', '2026-08-12 12:20:00'),
(3, 1, '2026-08-11 14:00:00', '2026-08-13 14:00:00', '2026-08-13 13:30:00', '2026-08-11 14:00:00', '2026-08-13 13:30:00'),
(4, 2, '2026-08-12 15:00:00', '2026-08-14 15:00:00', '2026-08-14 14:50:00', '2026-08-12 15:00:00', '2026-08-14 14:50:00'),
(5, 3, '2026-08-13 16:00:00', '2026-08-15 16:00:00', '2026-08-15 15:20:00', '2026-08-13 16:00:00', '2026-08-15 15:20:00'),
(1, 4, '2026-08-14 09:00:00', '2026-08-16 09:00:00', '2026-08-16 08:10:00', '2026-08-14 09:00:00', '2026-08-16 08:10:00'),
(2, 5, '2026-08-15 10:00:00', '2026-08-17 10:00:00', '2026-08-17 09:40:00', '2026-08-15 10:00:00', '2026-08-17 09:40:00'),

(1, 1, '2026-09-04 09:00:00', '2026-09-06 09:00:00', '2026-09-06 08:30:00', '2026-09-04 09:00:00', '2026-09-06 08:30:00'),
(2, 2, '2026-09-05 10:00:00', '2026-09-07 10:00:00', '2026-09-07 09:30:00', '2026-09-05 10:00:00', '2026-09-07 09:30:00'),
(3, 3, '2026-09-06 11:00:00', '2026-09-08 11:00:00', '2026-09-08 10:40:00', '2026-09-06 11:00:00', '2026-09-08 10:40:00'),
(4, 4, '2026-09-07 12:00:00', '2026-09-09 12:00:00', '2026-09-09 11:20:00', '2026-09-07 12:00:00', '2026-09-09 11:20:00'),
(5, 5, '2026-09-08 13:00:00', '2026-09-10 13:00:00', '2026-09-10 12:45:00', '2026-09-08 13:00:00', '2026-09-10 12:45:00');
-- Create a view showing late check-ins by user and device
CREATE VIEW late_checkins AS
SELECT
    transactions.user_id,
    transactions.inventory_id,
    inventory.description,
    COUNT(*) AS total_late_checkins
FROM transactions
JOIN inventory
    ON transactions.inventory_id = inventory.id
WHERE transactions.actual_checkin_time > transactions.scheduled_checkin_time
GROUP BY
    transactions.user_id,
    transactions.inventory_id,
    inventory.description;
    -- Display all records from the late checkins view
SELECT * FROM late_checkins;
