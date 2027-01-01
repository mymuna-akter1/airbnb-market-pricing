SELECT
    city,
    COUNT(*) AS listings,
    ROUND(MEDIAN(price), 0) AS median_price,
    ROUND(MEDIAN(price / accommodates), 1) AS median_price_per_guest,
    ROUND(100.0 * AVG(CASE WHEN room_type = 'Entire home/apt' THEN 1 ELSE 0 END), 1) AS pct_entire_home,
    ROUND(100.0 * AVG(CASE WHEN calculated_host_listings_count >= 3 THEN 1 ELSE 0 END), 1) AS pct_listings_of_multi_hosts,
    ROUND(MEDIAN(number_of_reviews_ltm), 0) AS median_reviews_last_year
FROM listings
GROUP BY city
ORDER BY city;