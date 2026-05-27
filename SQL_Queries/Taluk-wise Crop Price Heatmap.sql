WITH taluk_list AS (
SELECT DISTINCT taluk
FROM `chikkaballapur-smart-bazaar.smart_bazaar.market_locations`
),

price_data AS (
SELECT
taluk,

ROUND(AVG(
CASE
WHEN unit='Quintal' THEN modal_price/100
WHEN unit='Kg' AND modal_price > 500 THEN modal_price/100
WHEN unit='Kg' THEN modal_price
END
),2) AS avg_price_per_kg

FROM `chikkaballapur-smart-bazaar.smart_bazaar.market_prices_daily`
WHERE crop_name='Tomato'
GROUP BY taluk
)

SELECT
t.taluk,
'Tomato' AS crop_name,
p.avg_price_per_kg
FROM taluk_list t
LEFT JOIN price_data p
ON t.taluk = p.taluk
ORDER BY t.taluk;
