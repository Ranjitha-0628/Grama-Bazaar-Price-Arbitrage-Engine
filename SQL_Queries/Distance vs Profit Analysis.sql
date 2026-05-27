WITH latest_price AS (
SELECT
market_id,
market_name,
crop_name,
date,

CASE
WHEN unit = 'Quintal' THEN modal_price / 100
WHEN unit = 'Kg' AND modal_price > 500 THEN modal_price / 100
WHEN unit = 'Kg' THEN modal_price
END AS price_per_kg

FROM `chikkaballapur-smart-bazaar.smart_bazaar.market_prices_daily`

WHERE crop_name = 'Tomato'

QUALIFY ROW_NUMBER() OVER (
PARTITION BY market_id, crop_name
ORDER BY date DESC
)=1
)

SELECT
p.market_name,
p.crop_name,
t.village_name,
t.distance_km,
ROUND(p.price_per_kg,2) AS price_per_kg,

ROUND(
(1000 * p.price_per_kg)
- (t.distance_km * t.fuel_rate_per_km),
2) AS approx_profit

FROM latest_price p

JOIN `chikkaballapur-smart-bazaar.smart_bazaar.transport_routes` t
ON p.market_id = t.market_id

WHERE t.village_id = 'VIL001'

ORDER BY approx_profit DESC;
