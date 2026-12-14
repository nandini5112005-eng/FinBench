# Optional: Build the Power BI Version

The main deliverable of this project is `dashboard.html` (a live, hosted
dashboard — no install needed). If you also want a Power BI version to
demonstrate that tool specifically, use `data/IT_Sector_Financial_Data.xlsx`
as your source and follow the steps below.

1. **Install Power BI Desktop** (free, Windows only) from powerbi.microsoft.com.
2. **Import the data** — Home → Get Data → Excel Workbook → select
   `data/IT_Sector_Financial_Data.xlsx` → load all 6 sheets.
3. **Check the data model** — Model view → confirm the tables are linked on
   the `company` field (draw the relationship manually if not auto-detected).
4. **Build visuals** in Report view:
   - Line chart: `fiscal_year` (x) vs `revenue` (y), legend by `company`
   - Bar chart: `company` vs `net_profit_margin_pct` (from `ratios`)
   - Scatter chart: `debt_to_equity` (x) vs `roe_pct` (y)
   - Table: `latest_year_ranking`
5. **Add a text box** with 2–3 lines of takeaway analysis (see `INSIGHTS.md`
   for ready-made findings you can adapt).
6. **Save** as `.pbix`, and `File → Export → PDF` if you want a static copy
   to include in this repo alongside the HTML version.
