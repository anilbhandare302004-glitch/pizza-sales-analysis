# Pizza Sales Analysis | Excel, MySQL & Power BI

An end-to-end data analytics portfolio project exploring a fictional pizza restaurant's sales from January to December 2015. The project turns four relational CSV files into business KPIs, SQL analysis and a two-page interactive Power BI report.

## Business objectives

- Measure revenue, order volume and product demand.
- Identify busy days, peak ordering hours and monthly sales trends.
- Compare performance across pizza categories and sizes.
- Identify the best and worst-selling pizza types by revenue, quantity and unique orders.
- Provide actionable recommendations for staffing, stock planning and menu review.

## Dataset

Source: [Maven Analytics – Pizza Place Sales](https://fe.mavenanalytics.io/data-playground/pizza-place-sales) (listed as Public Domain by the provider).

| Table | Records | Description |
| --- | ---: | --- |
| `orders` | 21,350 | Order identifiers, dates and times |
| `order_details` | 48,620 | Individual sales lines and quantities |
| `pizzas` | 96 | Pizza variants, sizes and unit prices |
| `pizza_types` | 32 | Pizza names, categories and ingredients |

Each row of the combined `sales_data` SQL view represents an order line, not an entire order. Of 96 catalog variants, 91 have recorded sales.

## Tools and workflow

| Tool | Application |
| --- | --- |
| Microsoft Excel 2007 | CSV inspection, missing-value and duplicate checks, data validation, PivotTables and charts |
| MySQL 8.0 / Workbench | Relational schema, primary and foreign keys, bulk CSV import, JOINs, SQL views and 20 analytical queries |
| Power BI Desktop | MySQL integration, Power Query, DAX, data visualization and interactive report navigation |

```mermaid
flowchart LR
    A[Four CSV files] --> B[Excel validation]
    B --> C[MySQL tables]
    C --> D[sales_data SQL view]
    D --> E[Power Query and DAX]
    E --> F[Two-page Power BI report]
```

## Key performance indicators

Full-year results with report filters cleared:

| KPI | Result |
| --- | ---: |
| Total revenue | $817,860.05 |
| Total orders | 21,350 |
| Total pizzas sold | 49,574 |
| Average order value | $38.31 |
| Average pizzas per order | 2.32 |
| Distinct pizza variants sold | 91 |

Revenue is calculated as quantity multiplied by unit price. Unique orders are counted using distinct order IDs to prevent double counting.

## Power BI dashboard

### Page 1 — Sales Overview

Six KPI cards, daily and hourly order trends, monthly revenue trends, and revenue by pizza category and size. Date, category and size slicers allow users to explore the results.

![Sales Overview](06_Screenshot/Screenshot%20%28629%29.png)

### Page 2 — Best & Worst Sellers

Six ranking charts showing the top and bottom five pizza types by revenue, quantity and unique orders, with interactive slicers and page navigation.

![Best and Worst Sellers](06_Screenshot/Screenshot%20%28630%29.png)

[View dashboard PDF](05_Power%20bi/Pizza_Sales_Dashboard.pdf) · [Download Power BI report](05_Power%20bi/Pizza_Sales_Dashboard.pbix)

## Key findings and recommendations

| Finding | Business recommendation |
| --- | --- |
| Friday has the highest recorded order count. | Plan staffing and ingredient preparation for busy days. |
| Midday and early evening show strong demand. | Align kitchen capacity with peak hours. |
| Classic leads category revenue, at about $220.05K. | Maintain availability of popular Classic products. |
| Large pizzas lead size-wise revenue. | Monitor stock and test targeted offers. |
| Thai Chicken leads product revenue; Classic Deluxe leads quantity and unique orders. | Prioritize availability and monitor performance. |
| Brie Carre ranks lowest in the full-year sales analysis. | Investigate demand, pricing and availability before adjusting the menu. |
| Five catalog variants have no recorded sales. | Investigate whether they were offered or available. |

[Detailed business insights](07_Documentation/Business_Insights.md) · [Project report](07_Documentation/Project_Report.pdf)

## Repository structure

```text
Pizza-Sales-Analysis/
├── 01_Raw data/
├── 02_Cleaned data/
├── 03_Excel/
│   └── Pizza_Sales_Data_Analysis.xlsx
├── 04_Sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_import.sql
│   ├── 03_create_view.sql
│   └── 04_sales_analysis.sql
├── 05_Power bi/
│   ├── Pizza_Sales_Dashboard.pbix
│   └── Pizza_Sales_Dashboard.pdf
├── 06_Screenshot/
│   ├── Screenshot (629).png
│   └── Screenshot (630).png
├── 07_Documentation/
│   ├── Business_Insights.md
│   └── Project_Report.pdf
└── README.md
```

## How to run the project locally

1. Download or clone the repository and open the Excel workbook to review the validation and PivotTables.
2. In MySQL Workbench, run `04_Sql/01_database_setup.sql` against a fresh project database.
3. Check the server's `secure_file_priv` setting. Copy the CSVs into the permitted import directory and update the local paths in the import script. Import parent tables before dependent tables (orders, pizza_types, pizzas, order_details). If using a temporary staging table for orders, create and populate it in the same session before transferring the records. Commit changes if autocommit is disabled.
4. Verify the four table counts, then run `03_create_view.sql` and `04_sales_analysis.sql` in the `pizza_sales` database.
5. Open the PBIX file in Power BI Desktop. The report uses imported data; refreshing from MySQL requires a running local server, MySQL Connector/NET, the SQL view and valid local credentials with read access. Update the data source settings if necessary. No database password is distributed with this project.
6. Clear the slicers to view full-year results. Use the page navigator to switch report pages (Ctrl + click in Desktop edit mode). The PDF and PNG previews can be viewed without installing Power BI.

## Limitations

- Revenue is not profit; cost and margin information is unavailable.
- The dataset does not include customer identifiers or inventory availability.
- Under product filters, average order value represents selected-item revenue divided by orders containing those items, rather than the complete basket value.
- Unsold variants cannot be assumed to have been available throughout the year.

## Skills demonstrated

Data cleaning and validation · Excel PivotTables · Relational databases · SQL JOINs and aggregations · SQL views · KPI analysis · Power Query · DAX · Interactive reporting · Business insight communication
