-- ============================================
-- HOTEL SYSTEM TABLES
-- ============================================

-- Table 1: Users (customers)
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL
);

-- Table 2: Bookings (room reservations)
CREATE TABLE bookings (
    booking_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    room_number TEXT,
    check_in DATE,
    check_out DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Table 3: Items (services/products they can buy)
CREATE TABLE items (
    item_id INTEGER PRIMARY KEY,
    item_name TEXT,
    rate DECIMAL(10,2)
);

-- Table 4: Booking Commercials (what each booking ordered)
CREATE TABLE booking_commercials (
    booking_commercial_id INTEGER PRIMARY KEY,
    booking_id INTEGER,
    item_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- ============================================
-- HOTEL SAMPLE DATA
-- ============================================

-- Users
INSERT INTO users VALUES (1, 'Alice Johnson', 'alice@email.com');
INSERT INTO users VALUES (2, 'Bob Smith', 'bob@email.com');
INSERT INTO users VALUES (3, 'Carol Davis', 'carol@email.com');

-- Items
INSERT INTO items VALUES (1, 'Mini Bar', 25.00);
INSERT INTO items VALUES (2, 'Room Service Dinner', 45.00);
INSERT INTO items VALUES (3, 'Spa Treatment', 120.00);
INSERT INTO items VALUES (4, 'Laundry', 15.00);

-- Bookings
INSERT INTO bookings VALUES (101, 1, '205', '2021-11-01', '2021-11-05');
INSERT INTO bookings VALUES (102, 2, '312', '2021-11-10', '2021-11-12');
INSERT INTO bookings VALUES (103, 1, '205', '2021-12-01', '2021-12-03');
INSERT INTO bookings VALUES (104, 3, '401', '2021-11-15', '2021-11-20');

-- Booking Commercials (what they ordered)
INSERT INTO booking_commercials VALUES (1, 101, 1, 3);  -- 3 mini bars
INSERT INTO booking_commercials VALUES (2, 101, 2, 1);  -- 1 dinner
INSERT INTO booking_commercials VALUES (3, 102, 3, 1);  -- 1 spa
INSERT INTO booking_commercials VALUES (4, 103, 4, 2);  -- 2 laundry
INSERT INTO booking_commercials VALUES (5, 104, 1, 2);  -- 2 mini bars
INSERT INTO booking_commercials VALUES (6, 104, 2, 2);  -- 2 dinners

-- Find the most recent booking's room number
SELECT room_number, check_in
FROM bookings
ORDER BY check_in DESC
LIMIT 1;

-- Calculate total bill for each booking in Nov 2021
SELECT 
    b.booking_id,
    b.room_number,
    SUM(bc.quantity * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE b.check_in BETWEEN '2021-11-01' AND '2021-11-30'
GROUP BY b.booking_id;

-- Same as Q2, but only show bills over 1000
SELECT 
    b.booking_id,
    SUM(bc.quantity * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
GROUP BY b.booking_id
HAVING total_bill > 1000;

-- Most ordered item in each month
WITH monthly_orders AS (
    SELECT 
        strftime('%Y-%m', b.check_in) AS month,
        i.item_name,
        SUM(bc.quantity) AS total_quantity,
        RANK() OVER (PARTITION BY strftime('%Y-%m', b.check_in) ORDER BY SUM(bc.quantity) DESC) AS rank_highest,
        RANK() OVER (PARTITION BY strftime('%Y-%m', b.check_in) ORDER BY SUM(bc.quantity) ASC) AS rank_lowest
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    GROUP BY month, i.item_name
)
SELECT month, item_name, total_quantity,
    CASE 
        WHEN rank_highest = 1 THEN 'Most Ordered'
        WHEN rank_lowest = 1 THEN 'Least Ordered'
    END AS rank_type
FROM monthly_orders
WHERE rank_highest = 1 OR rank_lowest = 1;