# IT Sector Financial Performance Dashboard

A SQL-driven financial analysis of 5 major Indian IT services companies —
**TCS, Infosys, Wipro, HCL Technologies, and Tech Mahindra** — over
FY2021–FY2025, covering growth, profitability, and capital efficiency,
visualized in an interactive dashboard.

**[Live Dashboard →](dashboard.html)** *(open directly, or host via GitHub Pages — see below)*

![Revenue Trend](docs/images/revenue_trend.png)

## Tech stack
- **SQL (SQLite)** — schema design + analysis layer using window functions (`LAG`, `RANK`)
- **Python (pandas)** — data export and transformation
- **HTML/CSS + Chart.js** — interactive dashboard, no install required to view

## Key findings
- **TCS leads on profitability** — highest FY2025 net margin (19.1%) and ROE (30.7%) in the peer set
- **Infosys grew fastest** — 12.9% 5-year revenue CAGR, ahead of larger-revenue TCS (11.7%)
- **Every company deleveraged** — debt-to-equity fell across the board from FY21 to FY25
- **Tech Mahindra lagged** — margin fell from 8.1% to a low of 5.6% before a partial FY25 recovery
- **FY2025 showed operating leverage sector-wide** — net income grew faster than revenue at every company

Full write-up with the numbers behind each finding: [`docs/INSIGHTS.md`](docs/INSIGHTS.md)

## Dashboard preview
| Net Profit Margin | ROE vs. Leverage |
|---|---|
| ![Margin](docs/images/profit_margin.png) | ![ROE](docs/images/roe_vs_leverage.png) |

| 5-Year Revenue CAGR |
|---|
| ![CAGR](docs/images/revenue_cagr.png) |

## Project structure
```
├── dashboard.html                       # Live interactive dashboard (open in any browser)
├── README.md
├── data/
│   ├── finance.db                       # SQLite database (tables + views)
│   ├── companies.csv
│   ├── financials.csv                   # Raw financials, FY21–FY25
│   ├── yoy_growth.csv                   # YoY growth (from SQL view)
│   ├── ratios.csv                       # Margin, ROE, ROA, debt-to-equity (from SQL view)
│   ├── latest_year_ranking.csv          # FY25 ranking (from SQL view)
│   ├── revenue_cagr.csv                 # 5-year CAGR (from SQL view)
│   └── IT_Sector_Financial_Data.xlsx    # All of the above in one workbook
├── sql/
│   ├── schema.sql                       # Table definitions
│   └── queries.sql                      # Views: yoy_growth, ratios, latest_year_ranking, revenue_cagr
└── docs/
    ├── INSIGHTS.md                      # Full findings write-up
    ├── images/                          # Chart PNGs used above
    └── POWERBI_OPTIONAL.md              # Steps to also build a Power BI version
```

## Data note
Figures are illustrative approximations for portfolio purposes, not pulled
live from filings. The schema and SQL are built so real figures (from annual
reports or Screener.in) can be swapped in without any structural changes.

## Approach
1. **Modeled** company financials in a normalized SQLite schema (`companies`, `financials`)
2. **Analyzed** using SQL views built with window functions:
   - `LAG()` for year-over-year growth
   - `RANK()` for a latest-year profitability/ROE leaderboard
   - `POWER()` across first/last year for CAGR
3. **Visualized** in an interactive HTML dashboard (Chart.js) — live in the browser, no software install needed to view

## How to view
- **Fastest:** download this repo and open `dashboard.html` in any browser
- **As a live link:** enable GitHub Pages on this repo (Settings → Pages → Deploy from branch → root), then share `https://<your-username>.github.io/<repo-name>/dashboard.html`
- **The raw data:** open `data/finance.db` in any SQLite client, or the `.csv` files directly

## Resume line
> Built a SQL-driven financial performance analysis of 5 IT services companies
> (FY21–FY25); used window functions (LAG, RANK) to compute YoY growth,
> profitability rankings, and CAGR; visualized findings in an interactive
> dashboard.

## Author
Nandini Joshi
