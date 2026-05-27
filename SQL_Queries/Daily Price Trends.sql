SELECT
date,
crop_name,

ROUND(AVG(
CASE
WHEN unit = 'Quintal' THEN modal_price / 100
WHEN unit = 'Kg' AND modal_price > 500 THEN modal_price / 100
WHEN unit = 'Kg' THEN modal_price
END
),2) AS avg_price_per_kg

FROM `chikkaballapur-smart-bazaar.smart_bazaar.market_prices_daily`

WHERE crop_name = 'Tomato'

GROUP BY date, crop_name
ORDER BY date;
