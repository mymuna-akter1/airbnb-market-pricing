SELECT
    city,
    CASE
        WHEN calculated_host_listings_count = 1 THEN '1 listing'
        WHEN calculated_host_listings_count <= 3 THEN '2 to 3 listings'
        WHEN calculated_host_listings_count <= 10 THEN '4 to 10 listings'
        ELSE 'more than 10 listings'
    END AS host_size,
    COUNT(*) AS listings,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY city), 1) AS pct_of_city
FROM listings
GROUP BY city, host_size
ORDER BY city, host_size;