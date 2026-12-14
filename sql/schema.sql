-- ============================================================
-- Schema: IT Sector Financial Performance Analysis
-- ============================================================

CREATE TABLE companies (
    company_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    sector TEXT NOT NULL
);

CREATE TABLE financials (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_id INTEGER NOT NULL,
    fiscal_year INTEGER NOT NULL,
    revenue REAL NOT NULL,
    net_income REAL NOT NULL,
    total_expenses REAL NOT NULL,
    total_assets REAL NOT NULL,
    total_liabilities REAL NOT NULL,
    shareholder_equity REAL NOT NULL,
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);
