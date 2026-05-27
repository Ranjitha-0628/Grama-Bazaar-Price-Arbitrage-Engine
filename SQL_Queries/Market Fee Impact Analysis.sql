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
p.date,
ROUND(p.price_per_kg,2) AS price_per_kg,

f.market_entry_fee,
f.loading_fee,
f.commission_percent,

ROUND((1000 * p.price_per_kg) * f.commission_percent / 100,2) AS commission_amount,

ROUND(
f.market_entry_fee
+ f.loading_fee
+ ((1000 * p.price_per_kg) * f.commission_percent / 100)
,2) AS total_fees,

ROUND(
(1000 * p.price_per_kg)
- (
f.market_entry_fee
+ f.loading_fee
+ ((1000 * p.price_per_kg) * f.commission_percent / 100)
)
,2) AS value_after_fees

FROM latest_price p

JOIN `chikkaballapur-smart-bazaar.smart_bazaar.market_fees` f
ON p.market_id = f.market_id

ORDER BY total_fees DESC;
