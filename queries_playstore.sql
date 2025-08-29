-- Query 0
SELECT * FROM analytics

-- 1. Record with ID 1880
SELECT * FROM analytics
  WHERE id = '1880';

-- 2. ID + app name for apps updated on 2018-08-01
SELECT id, app_name FROM analytics
WHERE last_updated = '2018-08-01 00:00:01';

-- 3. Count apps per category (e.g., "Family | 1972")
SELECT category, COUNT(*) FROM analytics
GROUP BY category;

-- 4. Top 5 most-reviewed apps
SELECT * FROM analytics
ORDER BY reviews DESC NULLS FIRST
LIMIT 5;

-- 5. Most reviews with rating >= 4.8 (full record)
SELECT * FROM analytics
WHERE rating >= '4.8'
ORDER BY reviews DESC
LIMIT 1;

-- 6. Average rating per category (high → low)

SELECT category, AVG(rating) AS avg_rating FROM analytics
GROUP BY category
ORDER BY avg;  -- should be ORDER BY avg_rating DESC

-- 7. Most expensive app with rating < 3
SELECT app_name, price, rating FROM analytics
WHERE rating <= 3
ORDER BY price DESC
LIMIT 1;

-- 8. min_installs <= 50, has a rating; highest rated first
SELECT * FROM analytics
WHERE min_installs <= 50
  AND rating IS NOT NULL
ORDER BY rating DESC, reviews DESC;  -- OK extra tie-break

-- 9. names rated < 3 with at least 10000 reviews
SELECT app_name FROM analytics
WHERE rating < 3 AND reviews >= '10000';

-- 10. top 10 most-reviewed apps costing $0.10–$1.00
SELECT * FROM analytics
WHERE price BETWEEN 0.1 AND 1
ORDER BY reviews DESC
LIMIT 10;

-- 11. Most out-of-date app
-- Option 1: subquery
SELECT * FROM analytics
WHERE last_updated = (SELECT MIN(last_updated) FROM analytics);

-- Option 2: without subquery
SELECT * FROM analytics
ORDER BY last_updated DESC
LIMIT 1;

-- 12. Most expensive app
-- Option 1: subquery
SELECT * FROM analytics
WHERE price = (SELECT MAX(price) FROM analytics);

-- Option 2: without subquery
SELECT * FROM analytics
ORDER BY price ASC
LIMIT 1;

-- 13. Count all reviews
SELECT SUM(reviews) AS All the Reviews FROM analytics;

-- 14. Categories with more than 300 apps
SELECT category FROM analytics
GROUP BY category
HAVING COUNT(*) > '300';

-- 15. Highest proportion of min_installs to reviews among apps with >= 100,000 installs
-- Also reversed in many students’ answers; add cast to show the fix later.
SELECT app_name, reviews, min_installs,
       min_installs / reviews AS proportion
FROM analytics
WHERE min_installs >= 100000
ORDER BY proportion DESC
LIMIT 1;
