-- ============================================================
-- Finance Analytics Project: Company Financial Performance
-- SQL queries used to build the analysis layer for Power BI
-- ============================================================

-- 1. YoY Revenue & Net Income growth per company
CREATE VIEW IF NOT EXISTS yoy_growth AS
SELECT
    c.name AS company,
    f.fiscal_year,
    f.revenue,
    f.net_income,
    ROUND(
        (f.revenue - LAG(f.revenue) OVER (PARTITION BY f.company_id ORDER BY f.fiscal_year))
        * 100.0 / LAG(f.revenue) OVER (PARTITION BY f.company_id ORDER BY f.fiscal_year), 2
    ) AS revenue_growth_pct,
    ROUND(
        (f.net_income - LAG(f.net_income) OVER (PARTITION BY f.company_id ORDER BY f.fiscal_year))
        * 100.0 / LAG(f.net_income) OVER (PARTITION BY f.company_id ORDER BY f.fiscal_year), 2
    ) AS net_income_growth_pct
FROM financials f
JOIN companies c ON c.company_id = f.company_id;

-- 2. Profitability & leverage ratios per company per year
CREATE VIEW IF NOT EXISTS ratios AS
SELECT
    c.name AS company,
    f.fiscal_year,
    ROUND(f.net_income * 100.0 / f.revenue, 2)               AS net_profit_margin_pct,
    ROUND(f.net_income * 100.0 / f.shareholder_equity, 2)      AS roe_pct,
    ROUND(f.total_liabilities * 1.0 / f.shareholder_equity, 2) AS debt_to_equity,
    ROUND(f.net_income * 100.0 / f.total_assets, 2)            AS roa_pct
FROM financials f
JOIN companies c ON c.company_id = f.company_id;

-- 3. Latest-year ranking (financial health scorecard)
CREATE VIEW IF NOT EXISTS latest_year_ranking AS
SELECT
    c.name AS company,
    f.fiscal_year,
    f.revenue,
    f.net_income,
    ROUND(f.net_income * 100.0 / f.revenue, 2) AS net_profit_margin_pct,
    ROUND(f.net_income * 100.0 / f.shareholder_equity, 2) AS roe_pct,
    RANK() OVER (ORDER BY f.net_income * 100.0 / f.revenue DESC) AS margin_rank,
    RANK() OVER (ORDER BY f.net_income * 100.0 / f.shareholder_equity DESC) AS roe_rank
FROM financials f
JOIN companies c ON c.company_id = f.company_id
WHERE f.fiscal_year = (SELECT MAX(fiscal_year) FROM financials);

-- 4. 5-year CAGR (compound annual growth rate) for revenue, per company
CREATE VIEW IF NOT EXISTS revenue_cagr AS
SELECT
    c.name AS company,
    MIN(f.fiscal_year) AS start_year,
    MAX(f.fiscal_year) AS end_year,
    ROUND(
        (POWER(
            (SELECT revenue FROM financials f2 WHERE f2.company_id = f.company_id AND f2.fiscal_year = (SELECT MAX(fiscal_year) FROM financials)) * 1.0 /
            (SELECT revenue FROM financials f3 WHERE f3.company_id = f.company_id AND f3.fiscal_year = (SELECT MIN(fiscal_year) FROM financials)),
            1.0 / (MAX(f.fiscal_year) - MIN(f.fiscal_year))
        ) - 1) * 100, 2
    ) AS revenue_cagr_pct
FROM financials f
JOIN companies c ON c.company_id = f.company_id
GROUP BY c.name;
