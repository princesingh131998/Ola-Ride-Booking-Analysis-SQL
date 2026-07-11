# Power BI Dashboard Preview

This is a Markdown preview of the planned Power BI report. Build the same pages in Power BI Desktop using the measures in [DAX_Measures.dax](DAX_Measures.dax).

```mermaid
flowchart LR
    A[Ola Booking CSV] --> B[Power Query<br/>Clean and type data]
    B --> C[Power BI Data Model<br/>booking table + DAX measures]
    C --> D[Booking Overview]
    C --> E[Customer & Driver Insights]
    C --> F[Revenue & Payments]
```

## Page 1 — Booking Overview

```text
┌────────────────────────────────────────────────────────────────────────────────────┐
│  Ola Ride Booking Analysis                                      [Sample Dashboard] │
├───────────────────┬───────────────────┬────────────────────┬───────────────────────┤
│  Total Bookings   │  Successful Rides │  Total Booking Val │  Cancellation Rate    │
│       10,000      │       6,200       │     ₹ 2.15M         │       18.4%           │
├───────────────────────────────────────────┬────────────────────────────────────────┤
│  Booking Value by Date                     │  Booking Status                         │
│  ₹                                        │       ┌───────────┐                      │
│  │        ╭──╮   ╭──╮                      │       │ Success   │                      │
│  │   ╭───╯  ╰───╯  ╰──                      │       │ Cancelled │                      │
│  └──────────────────────── Date            │       │ Incomplete│                      │
│                                             │       └───────────┘                      │
├───────────────────────────────────────────┴────────────────────────────────────────┤
│  Bookings by Vehicle Type     ▅▅▅  Auto   ▆▆▆  Prime Sedan   ▃▃▃  Bike              │
├────────────────────────────────────────────────────────────────────────────────────┤
│  Filters:  [Date ▾]   [Vehicle Type ▾]   [Payment Method ▾]   [Booking Status ▾]    │
└────────────────────────────────────────────────────────────────────────────────────┘
```

## Page 2 — Customer & Driver Insights

```text
┌─────────────────────────────────────┬──────────────────────────────────────────────┐
│  Top 5 Customers by Booking Count   │  Cancellation Reasons                         │
│  Customer 001  ████████████          │  Driver personal/car issue  ██████████       │
│  Customer 002  ██████████            │  Customer changed mind       ████████         │
│  Customer 003  ████████              │  Driver not moving           ██████           │
├─────────────────────────────────────┼──────────────────────────────────────────────┤
│  Avg Customer Rating by Vehicle      │  Avg Driver Rating by Vehicle                 │
│  Prime Sedan  ★★★★☆                  │  Prime Sedan  ★★★★☆                           │
│  Prime Plus   ★★★★☆                  │  Auto         ★★★★☆                           │
└─────────────────────────────────────┴──────────────────────────────────────────────┘
```

## Page 3 — Revenue & Payments

```text
┌──────────────────────┬──────────────────────┬──────────────────────────────────────┐
│  Avg Booking Value   │  Avg Ride Distance   │  UPI Booking Value %                  │
│       ₹ 347          │       14.8 km        │              42.6%                     │
├─────────────────────────────────────┬──────────────────────────────────────────────┤
│  Revenue by Vehicle Type            │  Booking Value by Payment Method              │
│  Prime Sedan  ████████████          │  UPI     ██████████████                       │
│  Prime Plus   ██████████            │  Cash    ██████████                           │
│  Auto         ███████               │  Card    ███████                              │
└─────────────────────────────────────┴──────────────────────────────────────────────┘
```

> The figures are illustrative placeholders, not calculated results. Refresh the report with `ola_booking.csv` or the MySQL `booking` table to show actual values.
