SELECT
p.date,
p.market_name,
p.taluk,
p.crop_name,

ROUND(AVG(w.temperature_c),2) AS temperature_c,
ROUND(AVG(w.rainfall_mm),2) AS rainfall_mm,
ROUND(AVG(w.humidity_percent),2) AS humidity_percent,

SUM(p.arrivals_qty) AS total_arrivals

FROM `chikkaballapur-smart-bazaar.smart_bazaar.market_prices_daily` p

JOIN `chikkaballapur-smart-bazaar.smart_bazaar.weather_daily` w
ON p.date = w.date

WHERE p.crop_name = 'Tomato'

GROUP BY
p.date,
p.market_name,
p.taluk,
p.crop_name

ORDER BY
p.date,
total_arrivals DESC;
