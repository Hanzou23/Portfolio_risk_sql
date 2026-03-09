# Portfolio Risk Analytics (SQL + PostgreSQL)

## Goal
Build a reproducible portfolio risk analytics pipeline using PostgreSQL and SQL:
- daily returns
- volatility (daily & annualized)
- parametric VaR (95%/99%)
- historical VaR (1d/10d)
- scenario stress tests + contribution

## Tech Stack
- PostgreSQL
- DBeaver (SQL client)
- SQL: CTEs, JOINs, window functions (LAG), views, aggregations

## Data
- Positions: sample holdings (AAPL, MSFT, SPY) as of 2026-03-01
- Prices: synthetic daily OHLCV series (for demonstration)

## How to Run
1. Run `sql/01_schema.sql` to create tables.
2. Load data into `prices` and `positions` (see your inserts / seed script).
3. Run `sql/02_views.sql` to create `daily_returns`.
4. Run `sql/03_portfolio_metrics.sql` for volatility.
5. Run `sql/04_var.sql` for VaR.
6. Run `sql/05_stress_test.sql` for stress testing.

1) Run sql/01_schema.sql  
2) Run sql/01_seed_data.sql  
3) Run sql/02_views.sql  
4) Run sql/03_portfolio_metrics.sql  
5) Run sql/04_var.sql  
6) Run sql/05_stress_test.sql  

## Key Outputs (example)
- Portfolio value: ~54,798
- Daily volatility: ~0.00283
- Annualized volatility: ~4.5%
- Parametric VaR (95%/99%): ~255 / ~361
- Stress test P&L: -2%, -5%, -10%
