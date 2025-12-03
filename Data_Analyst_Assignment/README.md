# Data_Analyst_Assignment

This repository contains solutions for the PlatinumRx (Data Analyst) assignment covering SQL, Spreadsheets and Python.

## Project Structure

```
Data_Analyst_Assignment/
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql
│   ├── 02_Hotel_Queries.sql
│   ├── 03_Clinic_Schema_Setup.sql
│   └── 04_Clinic_Queries.sql
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx
├── Python/
│   ├── 01_Time_Converter.py
│   └── 02_Remove_Duplicates.py
├── web_demo/
│   ├── index.html
│   └── style.css
└── README.md
```

---

## Setup & How to run

### SQL
1. Run the schema files in order to create tables and insert sample rows:
   - `01_Hotel_Schema_Setup.sql`
   - `03_Clinic_Schema_Setup.sql`
2. Use `02_Hotel_Queries.sql` and `04_Clinic_Queries.sql` to run query answers. Note: some functions (DATE_FORMAT, ROW_NUMBER, WINDOW functions) may have different syntax in different RDBMS. Adapt `DATE_FORMAT` to `TO_CHAR` (Postgres) or `strftime` (SQLite) as needed.

### Spreadsheet (Ticket_Analysis.xlsx)
- The workbook contains two sheets: `ticket` and `feedbacks`.
- `feedbacks` includes a formula (INDEX/MATCH) to pull `created_at` based on `cms_id`:
  - Example formula used: `=INDEX(ticket!$B$2:$B$4, MATCH(A2, ticket!$E$2:$E$4, 0))`
- Helper columns `Same_Day?` and `Same_Hour?` are added to demonstrate how to compute tickets closed same day / same hour.
- Open in Excel or Google Sheets (Google Sheets will convert formulas automatically; verify the INDEX/MATCH references).

### Python
- Run converters:
  - `python Python/01_Time_Converter.py`
  - `python Python/02_Remove_Duplicates.py`

### Web demo (CSS)
- `web_demo/index.html` + `web_demo/style.css` provide a simple visual listing; open the HTML in a browser.

---

## Explanation of SQL Solutions (high level)

### Hotel system highlights
- **Q1**: Uses `ROW_NUMBER()` window function partitioned by `user_id` ordered by `booking_date DESC` to pick last room booked.
- **Q2**: Joins `booking_commercials` with `items` and sums `item_quantity * item_rate` filtering `bill_date` in November 2021.
- **Q3**: Aggregates bills by `bill_id` for October 2021 and filters with `HAVING SUM(...) > 1000`.
- **Q4**: Aggregates monthly item quantities and applies `RANK()`/`ROW_NUMBER()` to fetch most/least ordered item per month.
- **Q5**: Aggregates bills per user per month and uses `DENSE_RANK()` over bill amount descending to choose the second highest.

### Clinic system highlights
- **Revenue by channel**: Simple `GROUP BY sales_channel`.
- **Top customers**: Aggregate `SUM(amount)` per `uid` and sort descending.
- **Month wise profit**: Aggregate revenue and expense separately by month and join to compute profit & status.
- **Most profitable clinic per city**: Compute monthly profit per clinic and pick the max per city.
- **Second least profitable clinic per state**: Rank clinics by profit ascending and pick `ROW_NUMBER() = 2`.

---



