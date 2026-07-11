-- ===========================================================
-- OLA Ride Booking Analysis
-- Author   : Prince Kumar Singh
-- Database : ola
-- ===========================================================

USE ola;

-- Problem 1: Retrieve all successful bookings
SELECT *
FROM booking
WHERE booking_status = 'Success';

-- ---------------------------------------------------------
-- Problem 2: Average ride distance by vehicle type
SELECT
    vehicle_type,
    ROUND(AVG(ride_distance), 2) AS avg_distance
FROM booking
WHERE booking_status = 'Success'
GROUP BY vehicle_type
ORDER BY avg_distance DESC;

-- ---------------------------------------------------------
-- Problem 3: Total rides cancelled by customers
SELECT COUNT(*) AS customer_cancelled_rides
FROM booking
WHERE booking_status = 'Cancelled by Customer';

-- ---------------------------------------------------------
-- Problem 4: Top 5 customers by total bookings
SELECT
    customer_id,
    COUNT(*) AS total_bookings
FROM booking
GROUP BY customer_id
ORDER BY total_bookings DESC, customer_id
LIMIT 5;

-- ---------------------------------------------------------
-- Problem 5: Driver-cancelled rides due to personal and car issues
SELECT COUNT(*) AS driver_cancelled_personal_or_car_issues
FROM booking
WHERE booking_status = 'Cancelled by Driver'
  AND cancelled_rides_by_driver IN ('Personal & Car related issue', 'Personal and Car related issue');

-- ---------------------------------------------------------
-- Problem 6: Maximum and minimum driver rating for Prime Sedan
SELECT
    MAX(driver_ratings) AS max_driver_rating,
    MIN(driver_ratings) AS min_driver_rating
FROM booking
WHERE vehicle_type = 'Prime Sedan'
  AND driver_ratings IS NOT NULL;

-- ---------------------------------------------------------
-- Problem 7: Successful rides paid using UPI
SELECT *
FROM booking
WHERE booking_status = 'Success'
  AND payment_method = 'UPI';

-- ---------------------------------------------------------
-- Problem 8: Average customer rating per vehicle type
SELECT
    vehicle_type,
    ROUND(AVG(customer_rating), 2) AS avg_customer_rating
FROM booking
WHERE booking_status = 'Success'
  AND customer_rating IS NOT NULL
GROUP BY vehicle_type
ORDER BY avg_customer_rating DESC;

-- ---------------------------------------------------------
-- Problem 9: Total booking value from successful rides
SELECT ROUND(SUM(booking_value), 2) AS total_booking_value
FROM booking
WHERE booking_status = 'Success';

-- ---------------------------------------------------------
-- Problem 10: Incomplete rides with their reasons
SELECT
    booking_id,
    customer_id,
    vehicle_type,
    pickup_location,
    drop_location,
    incomplete_rides_reason
FROM booking
WHERE booking_status = 'Incomplete'
ORDER BY booking_date, booking_time;
