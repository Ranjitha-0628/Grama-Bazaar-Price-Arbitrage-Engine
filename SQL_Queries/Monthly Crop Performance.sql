SELECT
EXTRACT(YEAR FROM date) AS year,
EXTRACT(MONTH FROM date) AS month,
crop_name,

ROUND(AVG(
CASE
WHEN unit = 'Quintal' THEN modal_price / 100
WHEN unit = 'Kg' AND modal_price > 500 THEN modal_price / 100
WHEN unit = 'Kg' THEN modal_price
END
),2) AS avg_price_per_kg,

SUM(arrivals_qty) AS total_arrivals,

COUNT(DISTINCT market_id) AS active_markets

FROM `chikkaballapur-smart-bazaar.smart_bazaar.market_prices_daily`

WHERE crop_name = 'Tomato'

GROUP BY
year,
month,
crop_name

ORDER BY
year,
month;
