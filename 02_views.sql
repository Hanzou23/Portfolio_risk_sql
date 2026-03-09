--Views for reusable analytics

CREATE OR REPLACE VIEW daily_returns AS
SELECT
    price_date,
    ticker,
    close,
    LAG(close) OVER (PARTITION BY ticker ORDER BY price_date) AS prev_close,
    (close / LAG(close) OVER (PARTITION BY ticker ORDER BY price_date) - 1) AS daily_return
FROM prices;