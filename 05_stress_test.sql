-- Stress test: portfolio-level P&L under uniform shocks

WITH position_values AS (
    SELECT
        p.ticker,
        p.quantity,
        pr.close,
        (p.quantity * pr.close) AS market_value
    FROM positions p
    JOIN prices pr
      ON p.ticker = pr.ticker
     AND p.as_of_date = pr.price_date
),
portfolio_value AS (
    SELECT SUM(market_value) AS base_value
    FROM position_values
),
scenarios AS (
    SELECT 'Shock_-2%' AS scenario, (-0.02)::numeric AS shock
    UNION ALL SELECT 'Shock_-5%', (-0.05)::numeric
    UNION ALL SELECT 'Shock_-10%', (-0.10)::numeric
)
SELECT
    s.scenario,
    pv.base_value,
    s.shock,
    (pv.base_value * s.shock) AS pnl,
    (pv.base_value * (1 + s.shock)) AS shocked_value
FROM scenarios s
CROSS JOIN portfolio_value pv
ORDER BY s.shock;