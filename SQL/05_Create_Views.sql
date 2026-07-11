-- ===========================================================
-- Reusable views for Ola Ride Booking Analysis
-- ===========================================================

USE ola;

CREATE OR REPLACE VIEW successful_bookings AS
SELECT *
FROM booking
WHERE booking_status = 'Success';

CREATE OR REPLACE VIEW avg_ride_distance AS
SELECT
    vehicle_type,
    ROUND(AVG(ride_distance), 2) AS avg_distance
FROM booking
WHERE booking_status = 'Success'
GROUP BY vehicle_type;

CREATE OR REPLACE VIEW customer_cancelled_rides AS
SELECT *
FROM booking
WHERE booking_status = 'Cancelled by Customer';

CREATE OR REPLACE VIEW top_5_customers AS
SELECT
    customer_id,
    COUNT(*) AS total_bookings
FROM booking
GROUP BY customer_id
ORDER BY total_bookings DESC, customer_id
LIMIT 5;

CREATE OR REPLACE VIEW driver_personal_car_cancellations AS
SELECT *
FROM booking
WHERE booking_status = 'Cancelled by Driver'
  AND cancelled_rides_by_driver IN ('Personal & Car related issue', 'Personal and Car related issue');

CREATE OR REPLACE VIEW prime_sedan_driver_rating_range AS
SELECT
    MAX(driver_ratings) AS max_driver_rating,
    MIN(driver_ratings) AS min_driver_rating
FROM booking
WHERE vehicle_type = 'Prime Sedan'
  AND driver_ratings IS NOT NULL;

CREATE OR REPLACE VIEW upi_paid_rides AS
SELECT *
FROM booking
WHERE booking_status = 'Success'
  AND payment_method = 'UPI';

CREATE OR REPLACE VIEW avg_customer_rating_by_vehicle AS
SELECT
    vehicle_type,
    ROUND(AVG(customer_rating), 2) AS avg_customer_rating
FROM booking
WHERE booking_status = 'Success'
  AND customer_rating IS NOT NULL
GROUP BY vehicle_type;

CREATE OR REPLACE VIEW total_successful_booking_value AS
SELECT ROUND(SUM(booking_value), 2) AS total_booking_value
FROM booking
WHERE booking_status = 'Success';

CREATE OR REPLACE VIEW incomplete_rides AS
SELECT
    booking_id,
    customer_id,
    vehicle_type,
    pickup_location,
    drop_location,
    incomplete_rides_reason
FROM booking
WHERE booking_status = 'Incomplete';
