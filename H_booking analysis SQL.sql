SELECT * FROM bookings
LIMIT 100;



-- DATA REVIEW

-- Span of the data (BOOKING_DATE)

SELECT  TO_CHAR(MIN(booking_date),'DD Month YYYY') AS start_date,
		TO_CHAR(MAX(booking_date),'DD Month YYYY') AS end_date
FROM bookings;

-- Span of the data (STAY_DATE)

SELECT  TO_CHAR(MIN(stay_date),'DD Month YYYY') AS start_date,
		TO_CHAR(MAX(stay_date),'DD Month YYYY') AS end_date
FROM bookings;



-- BOOKING ANALYSIS

-- Count of Total bookings (NON-CANCELLED)

SELECT 'Number of customers' AS title,
		COUNT(booking_id) AS count
FROM bookings
WHERE status <> 'cancelled';


-- Count of customers by MONTH

SELECT  TO_CHAR(booking_date, 'Month') AS months,
		COUNT(booking_id) AS no_of_customers
FROM bookings
WHERE status <> 'cancelled'
GROUP BY EXTRACT(MONTH FROM booking_date), 
		 TO_CHAR(booking_date, 'Month')
ORDER BY EXTRACT(MONTH FROM booking_date), 
		 TO_CHAR(booking_date, 'Month');


-- Average stay duration

SELECT ROUND(AVG(no_of_nights),2) AS average_stay
FROM bookings
WHERE status <> 'cancelled';



-- NUMBER OF CUSTOMERS BY channel

SELECT  booking_channel,
		COUNT(*) AS no_of_bookings
FROM bookings
WHERE status <> 'cancelled'
GROUP BY booking_channel
ORDER BY no_of_bookings DESC;


-- NUMBER OF CUSTOMERS BY loyalty_level

SELECT loyalty_level, COUNT(*) AS no_of_bookings
FROM bookings
WHERE NOT status = 'cancelled'
GROUP BY loyalty_level
ORDER BY no_of_bookings DESC;



-- DAY WISE BOOKING TREND

SELECT day_of_the_week, COUNT(*) AS no_of_bookings
FROM bookings
WHERE status <> 'cancelled'
GROUP BY day_of_the_week
ORDER BY no_of_bookings DESC ;



-- Lead Time analysis / How far ahead customers book


SELECT lead_time_bins, COUNT(*) AS no_of_bookings
FROM bookings
WHERE status <> 'cancelled'
GROUP BY lead_time_bins
ORDER BY lead_time_bins ASC;


-- Weekdays VS Weekends Booking Analysis

SELECT 
CASE 
		WHEN day_of_the_week IN ('Monday','Tuesday','Wednesday','Thursday','Friday') THEN 'Weekday'
		ELSE 'Weekends'
END AS weekday_type,
COUNT(*) AS no_of_bookings
FROM bookings
WHERE status <> 'cancelled'
GROUP BY weekday_type;



-- Cancelled bookings

SELECT COUNT(*) AS no_of_bookings
FROM bookings
WHERE status = 'cancelled';



-- Cancellation Percentage

SELECT 
    (SUM(CASE 
	WHEN status = 'cancelled' THEN 1 
	ELSE 0 END) * 100.0) / COUNT(*) AS cancellation_pct
FROM bookings;



-- Cancelled bookings by channel

SELECT booking_channel ,COUNT(*) AS no_of_bookings
FROM bookings
WHERE status = 'cancelled'
GROUP BY booking_channel
ORDER BY no_of_bookings DESC;


-- Cancelled bookings by LOYALTY_LEVEL

SELECT loyalty_level ,COUNT(*) AS no_of_bookings
FROM bookings
WHERE status = 'cancelled'
GROUP BY loyalty_level
ORDER BY no_of_bookings DESC;




-- REVENUE ANALYSIS

-- Total revenue

SELECT SUM(expt_revenue) AS reveneue
FROM bookings
WHERE status <> 'cancelled';



-- -- Monthly Revenue

SELECT 
		TO_CHAR(booking_date,'Month YYYY') AS months , 
		SUM(expt_revenue) AS revenue		
FROM bookings
WHERE status <> 'cancelled'
GROUP BY TO_CHAR(booking_date,'Month YYYY') ,
		 EXTRACT(YEAR FROM booking_date),
		 EXTRACT(MONTH FROM booking_date)
		  		 
ORDER BY EXTRACT(YEAR FROM booking_date) ASC,
		 EXTRACT(MONTH FROM booking_date) ASC;



-- Average room price

SELECT 'Average room price' AS title, ROUND(AVG(room_rate),2) AS avg_room_price
FROM bookings;


-- Month Over Month revenue 

SELECT EXTRACT(MONTH FROM stay_date):: INT AS months,
		SUM(expt_revenue) as total_revenue,
		lag(SUM(expt_revenue)) OVER (ORDER BY EXTRACT(MONTH FROM stay_date)) AS previous_revenue
FROM bookings
WHERE stay_date BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY EXTRACT(MONTH FROM stay_date)
ORDER BY months ASC;



-- REVENUE THROUGH EACH LOYALTY TIER

SELECT loyalty_level,SUM(expt_revenue) AS revenue
FROM bookings
WHERE status <> 'cancelled'
GROUP BY loyalty_level
ORDER BY revenue DESC;



-- Revenue via Channel

SELECT booking_channel, SUM(expt_revenue) AS revenue
FROM bookings
WHERE status <> 'cancelled'
GROUP BY booking_channel
ORDER BY revenue DESC;



-- Revenue in Cancellation

SELECT SUM(expt_revenue) AS expt_lost_revenue
FROM bookings
WHERE status = 'Cancelled';