# Power Query Data Preparation

Apply these steps in Power BI before building the model. They make the report reliable and demonstrate a production-oriented data preparation workflow.

| Step | Action | Reason |
| --- | --- | --- |
| 1 | Rename the imported query to `booking`. | Keeps DAX and data-model names consistent. |
| 2 | Set `booking_date` to Date and `booking_time` to Time. | Enables valid time-based analysis. |
| 3 | Set booking value, distance, TAT, and ratings to Decimal Number. | Prevents text aggregation errors. |
| 4 | Trim and clean all text columns. | Removes hidden whitespace and inconsistent labels. |
| 5 | Replace empty cancellation and incomplete-reason values with null. | Preserves the difference between no reason and an actual reason. |
| 6 | Remove rows with a blank `booking_id`. | Prevents invalid records from affecting KPIs. |
| 7 | Remove duplicate `booking_id` rows after confirming they are duplicates. | Ensures booking counts are accurate. |
| 8 | Add a `Booking DateTime` column by combining date and time. | Supports future hourly booking analysis. |

## Recommended calculated column

Create this column after the data is loaded to flag completed bookings:

```DAX
Is Successful = IF(booking[booking_status] = "Success", 1, 0)
```

## Validation checklist

- `booking_id` has no duplicates.
- Booking status values use a consistent spelling for cancellation states.
- Ratings fall in the expected range, typically 1 to 5.
- Successful bookings have booking value and ride distance.
- Cancellation reasons are reviewed before interpreting cancellation charts.
