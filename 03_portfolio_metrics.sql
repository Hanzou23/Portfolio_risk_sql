--Portfolio return series and volatility

WITH position_values AS (
    SELECT
        p.ticker,
        p.quantity * pr.close AS market_value
    FROM positions p
    JOIN prices pr
      ON p.ticker = pr.ticker
     AND p.as_of_date = pr.price_date
),
weights AS (
    SELECT
        ticker,
        market_value / SUM(market_value) OVER () AS w
    FROM position_values
),
portfolio_returns AS (
    SELECT
        dr.price_date,
        SUM(w.w * dr.daily_return) AS portfolio_daily_return
    FROM daily_returns dr
    JOIN weights w
      ON dr.ticker = w.ticker
    WHERE dr.daily_return IS NOT NULL
    GROUP BY dr.price_date
),
vol AS (
    SELECT
        STDDEV_SAMP(portfolio_daily_return) AS daily_vol
    FROM portfolio_returns
)
SELECT
    daily_vol,
    daily_vol * SQRT(252.0) AS annualized_vol
FROM vol;