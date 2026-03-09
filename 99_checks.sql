-- Quick sanity checks

SELECT current_database();

SELECT ticker, COUNT(*) AS n_prices
FROM prices
GROUP BY ticker
ORDER BY ticker;

SELECT * FROM daily_returns
ORDER BY ticker, price_date
LIMIT 20;