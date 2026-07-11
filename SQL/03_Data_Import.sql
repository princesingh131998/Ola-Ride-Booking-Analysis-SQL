-- ===========================================================
-- Import ola_booking.csv
-- Update the file path to the absolute path on your MySQL host.
-- In MySQL Workbench, use Server > Data Import if LOCAL is disabled.
-- ===========================================================

USE ola;

LOAD DATA LOCAL INFILE 'C:/path/to/ola_booking.csv'
INTO TABLE booking
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    booking_id,
    @booking_date,
    @booking_time,
    booking_status,
    customer_id,
    vehicle_type,
    pickup_location,
    drop_location,
    @v_tat,
    @c_tat,
    cancelled_rides_by_customer,
    cancelled_rides_by_driver,
    incomplete_rides_reason,
    @booking_value,
    @ride_distance,
    @driver_ratings,
    @customer_rating,
    payment_method
)
SET
    booking_date = STR_TO_DATE(NULLIF(@booking_date, ''), '%d-%m-%Y'),
    booking_time = STR_TO_DATE(NULLIF(@booking_time, ''), '%H:%i:%s'),
    v_tat = NULLIF(@v_tat, ''),
    c_tat = NULLIF(@c_tat, ''),
    booking_value = NULLIF(@booking_value, ''),
    ride_distance = NULLIF(@ride_distance, ''),
    driver_ratings = NULLIF(@driver_ratings, ''),
    customer_rating = NULLIF(@customer_rating, '');

-- Quick validation after import
SELECT COUNT(*) AS total_rows_loaded FROM booking;
