# 🚖 Ola Ride Booking Analysis | SQL + Power BI

End-to-end data analytics project that turns Ola ride-booking data into business insights using MySQL and Power BI. The workflow covers data loading, quality checks, SQL analysis, a reusable reporting layer, and an interactive executive dashboard.

## Business objective

Help operations and business teams monitor booking health, revenue, customer behaviour, driver performance, payment preferences, and cancellation patterns. The analysis is designed to identify where bookings are lost and which vehicle, customer, and payment segments drive value.

## Tools used

- MySQL
- MySQL Workbench
- Power BI Desktop
- GitHub

## Analytics workflow

```text
CSV booking data → MySQL staging table → SQL analysis & views → Power BI model → Executive dashboard
```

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
├── PowerBI/
│   ├── DAX_Measures.dax
│   └── README.md
├── Screenshots/
├── README.md
├── LICENSE
└── .gitignore
```

## Dataset

The dataset includes booking ID, booking status, customer ID, vehicle type, route details, cancellation reason, booking value, ride distance, ratings, and payment method.

### Data quality checks

Before creating visuals, validate that booking IDs are unique, numerical fields have the correct data type, and cancellation reasons are populated only for cancelled bookings. The Power Query preparation checklist is in [PowerBI/Power_Query_Transformations.md](PowerBI/Power_Query_Transformations.md).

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

## Power BI dashboard

The Power BI dashboard is structured for stakeholder reporting and includes three focused pages:

| Page | Primary decisions supported |
| --- | --- |
| Booking Overview | Monitor volume, revenue, completion, and cancellations over time. |
| Customer & Driver Insights | Compare service quality, high-value customers, driver performance, and cancellation reasons. |
| Revenue & Payments | Understand vehicle contribution, payment mix, ride distance, and UPI adoption. |

The `PowerBI` folder contains DAX measures, data preparation steps, and a dashboard wireframe. It reports total bookings, successful rides, cancellation rate, booking value, ride distance, ratings, vehicle performance, payment methods, and cancellation reasons.

Use [PowerBI/README.md](PowerBI/README.md) to build `Ola_Ride_Booking_Dashboard.pbix` in Power BI Desktop. Then export dashboard images to `Screenshots/`.

See the GitHub-rendered [dashboard preview](PowerBI/Dashboard_Preview.md) for a visual layout of the three report pages.

## Key performance indicators

- Total bookings and successful bookings
- Customer and driver cancellation counts and cancellation rate
- Total and average booking value
- Total and average ride distance
- Average driver and customer ratings
- UPI booking value and payment-method mix

## Future improvements

- Date dimension and time-intelligence measures
- Incremental refresh and scheduled Power BI refresh
- Drill-through pages for vehicle type and customer details
- MySQL indexes and query performance benchmarking
- Forecasting and cancellation-risk modelling

## Author

Prince Kumar Singh

- LinkedIn: https://www.linkedin.com/in/prince-kumar-singh-650486233/
- GitHub: Add your GitHub URL : https://github.com/princesingh131998
