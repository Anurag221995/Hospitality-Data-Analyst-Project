SELECT * FROM hospitality.hospitality_data;

-- 1 Total Bookings Count
SELECT COUNT(*) AS total_bookings
FROM hospitality.hospitality_data;

-- 2  Total Revenue Generated
SELECT SUM(COALESCE(revenue_generated, 0)) AS total_revenue
FROM hospitality.hospitality_data;

-- 3 Revenue by Property
SELECT property_id,
       SUM(COALESCE(revenue_realized, 0)) AS total_revenue
FROM hospitality.hospitality_data
GROUP BY property_id
ORDER BY total_revenue DESC;

-- 4 Monthly Booking Trend (Year-wise)
SELECT 
  YEAR(booking_date) AS year,
  MONTH(booking_date) AS month,
  COUNT(*) AS total_bookings
FROM hospitality.hospitality_data
GROUP BY YEAR(booking_date), MONTH(booking_date)
ORDER BY year, month;

-- 5  Booking Status Distribution
SELECT booking_status,
       COUNT(*) AS total_bookings
FROM hospitality.hospitality_data
GROUP BY booking_status;

-- 6  Cancellation Rate
SELECT 
  ROUND(
    SUM(CASE WHEN booking_status = 'Cancelled' THEN 1 ELSE 0 END) 
    * 100.0 / COUNT(*), 2
  ) AS cancellation_percentage
FROM hospitality.hospitality_data;


-- 7 Average Rating by Room Category
SELECT room_category,
       ROUND(AVG(ratings_given), 2) AS avg_rating
FROM hospitality.hospitality_data
WHERE ratings_given IS NOT NULL
GROUP BY room_category;


-- 8 Average Stay Duration
SELECT ROUND(AVG(stay_duration), 2) AS avg_stay_duration
FROM hospitality.hospitality_data;


-- 9  Bookings by Country
SELECT country,
       COUNT(*) AS total_bookings
FROM hospitality.hospitality_data
GROUP BY country
ORDER BY total_bookings DESC;


-- 10 Payment Method Usage
SELECT payment_method,
       COUNT(*) AS total_transactions
FROM hospitality.hospitality_data
GROUP BY payment_method
ORDER BY total_transactions DESC;


-- 11 Loyalty vs Non-Loyalty Customers
SELECT is_loyalty_member,
       COUNT(*) AS total_bookings
FROM hospitality.hospitality_data
GROUP BY is_loyalty_member;


-- 12 Total Discount Given
SELECT SUM(COALESCE(discount_applied, 0)) AS total_discount
FROM hospitality.hospitality_data;


-- 13 Lost Revenue Due to Cancellations
SELECT SUM(COALESCE(revenue_generated, 0)) AS lost_revenue
FROM hospitality.hospitality_data
WHERE booking_status = 'Cancelled';


-- 14 Top 5 Customers by Revenue
SELECT customer_id,
       SUM(COALESCE(revenue_realized, 0)) AS total_spent
FROM hospitality.hospitality_data
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;


-- 15 Booking Channel Performance
SELECT booking_channel,
       COUNT(*) AS total_bookings,
       SUM(COALESCE(revenue_realized, 0)) AS total_revenue
FROM hospitality.hospitality_data
GROUP BY booking_channel
ORDER BY total_revenue DESC;


 
