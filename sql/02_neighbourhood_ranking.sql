WITH hood AS (
    SELECT
        city,
        neighbourhood_cleansed AS neighbourhood,
        COUNT(*) AS listings,
        MEDIAN(price) AS median_price
    FROM listings
    GROUP BY city, neighbourhood_cleansed
    HAVING COUNT(*) >= 30
)
SELECT
    *,
    RANK() OVER (PARTITION BY city ORDER BY median_price DESC) AS price_rank
FROM hood
ORDER BY city, price_rank;