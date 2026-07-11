-- ===========================================================
-- Create the booking table
-- Run 01_Create_Database.sql before this script.
-- ===========================================================

USE ola;

DROP TABLE IF EXISTS booking;

CREATE TABLE booking (
    booking_id VARCHAR(30) PRIMARY KEY,
    booking_date DATE,
    booking_time TIME,
    booking_status VARCHAR(50),
    customer_id VARCHAR(30),
    vehicle_type VARCHAR(50),
    pickup_location VARCHAR(150),
    drop_location VARCHAR(150),
    v_tat DECIMAL(10,2),
    c_tat DECIMAL(10,2),
    cancelled_rides_by_customer VARCHAR(255),
    cancelled_rides_by_driver VARCHAR(255),
    incomplete_rides_reason VARCHAR(255),
    booking_value DECIMAL(12,2),
    ride_distance DECIMAL(10,2),
    driver_ratings DECIMAL(3,2),
    customer_rating DECIMAL(3,2),
    payment_method VARCHAR(50)
);
