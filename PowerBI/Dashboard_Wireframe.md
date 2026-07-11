# Dashboard Wireframe

## Page 1 — Booking Overview

```text
┌─────────────────┬─────────────────┬──────────────────┬──────────────────┐
│ Total Bookings  │ Successful Rides│ Booking Value    │ Cancellation Rate│
└─────────────────┴─────────────────┴──────────────────┴──────────────────┘
┌──────────────────────────────┬───────────────────────────────────────────┐
│ Booking Value by Date        │ Booking Status Mix                        │
└──────────────────────────────┴───────────────────────────────────────────┘
┌──────────────────────────────┬───────────────────────────────────────────┐
│ Bookings by Vehicle Type     │ Slicers: Date, Vehicle, Status, Payment  │
└──────────────────────────────┴───────────────────────────────────────────┘
```

## Page 2 — Customer & Driver Insights

```text
┌──────────────────────────────┬───────────────────────────────────────────┐
│ Top 5 Customers              │ Cancellations by Reason                  │
├──────────────────────────────┼───────────────────────────────────────────┤
│ Customer Rating by Vehicle   │ Driver Rating by Vehicle                  │
└──────────────────────────────┴───────────────────────────────────────────┘
```

## Page 3 — Revenue & Payments

```text
┌─────────────────┬─────────────────┬──────────────────┐
│ Avg Booking Val │ Avg Ride Distance│ UPI Value %     │
└─────────────────┴─────────────────┴──────────────────┘
┌──────────────────────────────┬───────────────────────────────────────────┐
│ Revenue by Vehicle Type      │ Booking Value by Payment Method           │
└──────────────────────────────┴───────────────────────────────────────────┘
```

## Design standards

- Use a clean white background with Ola-inspired black, yellow, and green accents.
- Show currency with two decimals and rates as percentages.
- Keep one visual purpose per chart; avoid redundant pie charts.
- Use report-page tooltips and drill-through only where detail adds a clear decision-making benefit.
