# Pizza Sales Analysis | Business Insights

**Period:** January–December 2015  
**Tools:** Excel 2007, MySQL 8.0, Power BI Desktop  
**Dataset:** Pizza Place Sales (Maven Analytics)

## 1. Key performance indicators

| KPI | Full-year result |
| --- | ---: |
| Total revenue | $817,860.05 |
| Total orders | 21,350 |
| Total pizzas sold | 49,574 |
| Average order value | $38.31 |
| Average pizzas per order | 2.32 |
| Distinct pizza variants sold | 91 |

Revenue = quantity × unit price, summed over sales lines. Orders are counted distinctly to avoid double counting multi-item orders.

## 2. Business findings

| Finding | Recommended action |
| --- | --- |
| Friday has the highest recorded order count. | Prepare extra staffing and ingredients for busy weekdays. |
| Midday and early evening show high demand. | Align kitchen preparation and staff coverage with peak hours. |
| Classic is the leading revenue category (about $220.05K). | Maintain availability of popular Classic options. |
| Large pizzas generate the highest size-wise revenue. | Monitor ingredient supply and test relevant offers. |
| Thai Chicken leads product revenue; Classic Deluxe leads quantity and unique orders. | Prioritize availability and monitor performance. |
| Brie Carre is the lowest-ranked pizza type in the standard full-year results. | Investigate pricing, availability and demand before adjusting the menu. |
| Five of 96 catalog variants have no recorded sales. | Review whether these variants were offered, available or in demand. |

## 3. Dashboard usage

- **Sales Overview:** Six KPI cards, daily and hourly orders, monthly revenue, category and size revenue.
- **Best & Worst Sellers:** Top and bottom five pizza types by revenue, quantity and unique orders.
- Use date, category and size slicers to explore the data. Clear selections to restore full-year results.
- Use the page navigator to switch between report pages (Ctrl + click in Power BI Desktop editing mode).

## 4. Limitations

- Sales revenue is not profit; cost and margin data are unavailable.
- No customer identifier or inventory availability data is included.
- Under product filters, average order value uses selected-item revenue divided by orders containing selected items, not necessarily the full basket value.
- Product rankings are full-year reference findings; verify them against final unfiltered SQL and report outputs, especially Bottom 5 by Orders.
- This document is based on the project conversation and shared screenshots; the final PBIX and raw CSV files were not independently inspected.

## 5. Before publishing

Confirm all KPI values and six ranking charts, remove visual scrollbars where practical, clear filters, test navigation and refresh, and save the final report. Do not publish database credentials. Verify dataset redistribution terms before sharing source files.
