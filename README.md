# 🚖 Ola Ride Booking Analysis using SQL

MySQL project that analyzes Ola ride booking data to uncover booking, customer, driver, cancellation, payment, and revenue insights.

## Tools used

- MySQL
- MySQL Workbench
- GitHub

## Project structure

```text
Ola-Ride-Booking-Analysis-SQL/
├── Dataset/
│   └── ola_booking.csv
├── SQL/
│   ├── 01_Create_Database.sql
│   ├── 02_Create_Table.sql
│   ├── 03_Data_Import.sql
│   ├── 04_SQL_Analysis.sql
│   └── 05_Create_Views.sql
├── Screenshots/
├── README.md
├── LICENSE
└── .gitignore
```

## Dataset

The dataset includes booking ID, booking status, customer ID, vehicle type, route details, cancellation reason, booking value, ride distance, ratings, and payment method.

## Business questions answered

1. Retrieve successful bookings.
2. Find average ride distance by vehicle type.
3. Count rides cancelled by customers.
4. Identify the top five customers by number of bookings.
5. Count driver cancellations caused by personal or car issues.
6. Find maximum and minimum driver rating for Prime Sedan.
7. Retrieve successful rides paid using UPI.
8. Calculate average customer rating per vehicle type.
9. Calculate total booking value from successful rides.
10. List incomplete rides with their reasons.

## How to run

1. Add the source CSV as `Dataset/ola_booking.csv`.
2. Open the SQL files in MySQL Workbench and run them in numeric order.
3. In `03_Data_Import.sql`, replace `C:/path/to/ola_booking.csv` with the CSV's absolute path.
4. Run `04_SQL_Analysis.sql` for the reporting queries and `05_Create_Views.sql` to create reusable views.

> The import assumes the standard Ola dataset date format `DD-MM-YYYY` and time format `HH:MM:SS`. Adjust the two `STR_TO_DATE` formats if your CSV differs.

## SQL concepts demonstrated

`SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `LIMIT`, `COUNT()`, `SUM()`, `AVG()`, `MAX()`, `MIN()`, and `CREATE VIEW`.

## Future improvements

- Window functions and CTEs
- Stored procedures and triggers
- Indexing and query optimization
- Power BI dashboard

## Author

Prince Kumar Singh

- LinkedIn: Add your LinkedIn URL
- GitHub: Add your GitHub URL
