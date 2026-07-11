# Power BI Dashboard

Build an interactive Ola Ride Booking dashboard in Power BI Desktop using the project CSV or the MySQL `booking` table.

## Connect the data

### Option 1: CSV

1. Select **Get data > Text/CSV**.
2. Choose `../Dataset/ola_booking.csv`.
3. In Power Query, rename the imported table to `booking`.
4. Set data types: `booking_date` to Date; `booking_time` to Time; booking value, distance, TAT, and ratings to Decimal Number.
5. Select **Close & Apply**.

### Option 2: MySQL

1. Run the SQL scripts through `05_Create_Views.sql`.
2. Select **Get data > MySQL database** and connect to the `ola` database.
3. Import the `booking` table. Optionally import the reporting views for separate report pages.

## Add measures

Create the measures listed in [DAX_Measures.dax](DAX_Measures.dax). Set these formats:

| Measure | Format |
| --- | --- |
| Total Booking Value, Average Booking Value, UPI Booking Value | Currency |
| Cancellation Rate, UPI Booking Value % | Percentage (2 decimals) |
| Average Ride Distance, ratings | Decimal number (2 decimals) |

## Recommended dashboard layout

### Page 1 — Booking overview

- KPI cards: Total Bookings, Successful Bookings, Total Booking Value, Cancellation Rate
- Clustered column chart: Total Bookings by Vehicle Type
- Donut chart: Bookings by Booking Status
- Line chart: Total Booking Value by Booking Date
- Slicers: Booking Date, Vehicle Type, Payment Method, Booking Status

### Page 2 — Customer and driver insights

- Bar chart: Top 5 Customers by Total Bookings
- Column chart: Average Customer Rating by Vehicle Type
- Column chart: Average Driver Rating by Vehicle Type
- Bar chart: Cancellation Reasons by Customer and Driver
- Table: Booking ID, Customer ID, Vehicle Type, Booking Status, Booking Value

### Page 3 — Revenue and payment insights

- KPI cards: Average Booking Value, Average Ride Distance, UPI Booking Value %
- Donut chart: Total Booking Value by Payment Method
- Bar chart: Total Booking Value by Vehicle Type
- Map (optional): Bookings by Pickup Location

## Save and publish

Save the file as `PowerBI/Ola_Ride_Booking_Dashboard.pbix`. Export page images to `Screenshots/` and add them to the root README when ready.
