WITH latest_price AS (
SELECT
market_id,
market_name,
taluk,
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
),

ranked AS (
SELECT *,
ROW_NUMBER() OVER(ORDER BY price_per_kg ASC) AS cheapest_rank,
ROW_NUMBER() OVER(ORDER BY price_per_kg DESC) AS costly_rank
FROM latest_price
)

SELECT
CASE
WHEN cheapest_rank = 1 THEN 'Cheapest Market'
WHEN costly_rank = 1 THEN 'Costliest Market'
END AS market_type,

market_name,
taluk,
crop_name,
date,
ROUND(price_per_kg,2) AS price_per_kg

FROM ranked
WHERE cheapest_rank = 1 OR costly_rank = 1
ORDER BY price_per_kg;

