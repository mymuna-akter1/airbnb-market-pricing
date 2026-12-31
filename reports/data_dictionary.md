# Data dictionary: listings_clean.parquet

One row per Airbnb listing. 12,628 rows, 33 columns. Source: Inside Airbnb, CC BY 4.0, September 2026 scrapes. Prices are asking prices in USD, not what guests paid.

| Column | Meaning |
|---|---|
| id | Original Inside Airbnb listing id (identifier only, not a feature) |
| city | City name: Albany, Austin or Asheville |
| neighbourhood_cleansed | Neighbourhood from Inside Airbnb; stored as text in all three cities |
| latitude | Listing latitude |
| longitude | Listing longitude |
| property_type | Original Airbnb property type text |
| room_type | Entire home/apt, Private room, Shared room or Hotel room |
| accommodates | Number of guests the listing accommodates |
| bathrooms | Number of bathrooms, parsed from bathrooms_text; 40 rows missing |
| bedrooms | Number of bedrooms; empty for studios |
| beds | Number of beds |
| amenities | Original JSON list of amenities (text) |
| price | Nightly asking price in USD (number) |
| minimum_nights | Minimum stay in nights |
| number_of_reviews | Total number of reviews |
| number_of_reviews_ltm | Number of reviews in the last 12 months |
| review_scores_rating | Overall review score; empty when the listing has no reviews |
| host_is_superhost | Original t/f flag |
| calculated_host_listings_count | Number of listings the host has |
| availability_365 | Nights available in the next 365 days (not a model feature) |
| last_scraped | Date the listing was last scraped |
| log_price | Natural log of price; the model target |
| host_years | Years the host has been hosting (from hosts_time_as_host_years) |
| superhost | 1 if host_is_superhost is t, else 0 |
| has_reviews | 1 if number_of_reviews > 0, else 0 |
| property_group | Top 8 property types; everything else is Other |
| has_wifi | 1 if amenities contain Wifi or a variant (99.4% of listings) |
| has_kitchen | 1 if amenities contain Kitchen or a variant (includes Kitchenette and Outdoor kitchen) |
| has_air_conditioning | 1 if amenities contain Air conditioning or a variant (includes Central air conditioning) |
| has_washer | 1 if amenities contain Washer or a variant |
| has_parking | 1 if amenities contain parking or a variant |
| has_pool | 1 if amenities contain Pool or a variant |
| has_gym | 1 if amenities contain Gym or a variant |
