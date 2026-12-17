
SELECT current_database();

SELECT COUNT(*) AS total_rides
FROM public.bike_trips;


-- Question 1: How does the number of rides differ
-- between annual members and casual riders?

SELECT
    member_casual,
    COUNT(*) AS total_rides
FROM public.bike_trips
GROUP BY member_casual
ORDER BY total_rides DESC;



-- Question 2: How does the average ride duration
-- differ between annual members and casual riders?

SELECT
    member_casual,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY member_casual
ORDER BY avg_ride_minutes DESC;



-- Question 3: What is the maximum ride duration
-- for casual riders compared with annual members?

SELECT
    member_casual,
    ROUND(MAX(ride_length_minutes)::numeric, 2)
        AS max_ride_minutes
FROM public.bike_trips
GROUP BY member_casual
ORDER BY max_ride_minutes DESC;


-- Question 4: How does the number of rides vary
-- by day of the week for each rider type?

SELECT
    day_of_week,
    member_casual,
    COUNT(*) AS total_rides
FROM public.bike_trips
GROUP BY
    day_of_week,
    member_casual
ORDER BY
    CASE day_of_week
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END,
    member_casual;



-- Question 5: How does average ride duration vary
-- by day of the week for each rider type?

SELECT
    day_of_week,
    member_casual,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY
    day_of_week,
    member_casual
ORDER BY
    CASE day_of_week
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END,
    member_casual;


-- Question 5: How does average ride duration vary
-- by day of the week for each rider type?

SELECT
    day_of_week,
    member_casual,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY
    day_of_week,
    member_casual
ORDER BY
    CASE day_of_week
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END,
    member_casual;


-- Question 6: How does monthly ride volume differ
-- between casual riders and annual members?

SELECT
    month,
    member_casual,
    COUNT(*) AS total_rides
FROM public.bike_trips
GROUP BY
    month,
    member_casual
ORDER BY
    CASE month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END,
    member_casual;


-- Question 7: How does ride volume vary by hour
-- for casual riders and annual members?

SELECT
    start_hour,
    member_casual,
    COUNT(*) AS total_rides
FROM public.bike_trips
GROUP BY
    start_hour,
    member_casual
ORDER BY
    start_hour,
    member_casual;



-- Question 8: How does bike-type usage differ
-- between casual riders and annual members?

SELECT
    rideable_type,
    member_casual,
    COUNT(*) AS total_rides
FROM public.bike_trips
GROUP BY
    rideable_type,
    member_casual
ORDER BY
    rideable_type,
    total_rides DESC;



-- Question 9: How does average ride duration differ
-- by rider type and bike type?

SELECT
    rideable_type,
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY
    rideable_type,
    member_casual
ORDER BY
    rideable_type,
    member_casual;



-- Question 10: How does average ride duration vary
-- by month for casual riders and annual members?

SELECT
    month,
    member_casual,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY
    month,
    member_casual
ORDER BY
    CASE month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END,
    member_casual;



-- Question 11: Which day has the highest average
-- ride duration for each rider type?

SELECT
    member_casual,
    day_of_week,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY
    member_casual,
    day_of_week
ORDER BY
    member_casual,
    avg_ride_minutes DESC;


-- Question 12: What percentage of total rides
-- comes from casual riders versus annual members?

SELECT
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_rides
FROM public.bike_trips
GROUP BY member_casual
ORDER BY total_rides DESC;



-- Question 13: How many rides lasted longer than
-- 24 hours for each rider type?

SELECT
    member_casual,
    COUNT(*) AS rides_over_24_hours
FROM public.bike_trips
WHERE ride_length_minutes > 1440
GROUP BY member_casual
ORDER BY rides_over_24_hours DESC;



-- Step 14: Validate rides longer than 24 hours

SELECT
    ride_id,
    member_casual,
    started_at,
    ended_at,
    ride_length_minutes,
    ROUND(
        (EXTRACT(EPOCH FROM (ended_at - started_at)) / 60)::numeric,
        2
    ) AS calculated_minutes
FROM public.bike_trips
WHERE ride_length_minutes > 1440
ORDER BY ride_length_minutes DESC
LIMIT 10;



-- Step 15: Check consistency of recorded ride durations

SELECT
    COUNT(*) AS total_mismatched_rides
FROM public.bike_trips
WHERE
    ABS(
        ride_length_minutes
        - EXTRACT(EPOCH FROM (ended_at - started_at)) / 60
    ) > 0.02;



-- Step 16: Check for missing or invalid timestamps

SELECT
    COUNT(*) FILTER (
        WHERE started_at IS NULL
    ) AS missing_start_time,

    COUNT(*) FILTER (
        WHERE ended_at IS NULL
    ) AS missing_end_time,

    COUNT(*) FILTER (
        WHERE ended_at < started_at
    ) AS end_before_start

FROM public.bike_trips;



-- Step 17: Check for duplicate ride IDs

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT ride_id) AS unique_ride_ids,
    COUNT(*) - COUNT(DISTINCT ride_id) AS duplicate_id_rows
FROM public.bike_trips;


-- Step 18: Create a summary of rider behaviour

SELECT
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(
        AVG(ride_length_minutes)::numeric,
        2
    ) AS avg_ride_minutes,
    ROUND(
        MAX(ride_length_minutes)::numeric,
        2
    ) AS max_ride_minutes
FROM public.bike_trips
GROUP BY member_casual
ORDER BY total_rides DESC;



-- Step 19: Create a reusable rider summary view

CREATE OR REPLACE VIEW public.rider_summary AS
SELECT
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(
        AVG(ride_length_minutes)::numeric,
        2
    ) AS avg_ride_minutes,
    ROUND(
        MAX(ride_length_minutes)::numeric,
        2
    ) AS max_ride_minutes
FROM public.bike_trips
GROUP BY member_casual;


-- Step 20: Verify the rider summary view

SELECT *
FROM public.rider_summary
ORDER BY total_rides DESC;

CREATE OR REPLACE VIEW public.weekday_summary AS
SELECT
    day_of_week,
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY
    day_of_week,
    member_casual;

CREATE OR REPLACE VIEW public.weekday_summary AS
SELECT
    CASE day_of_week
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END AS weekday_order,
    day_of_week,
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY day_of_week, member_casual;

CREATE OR REPLACE VIEW public.weekday_summary AS
SELECT
    day_of_week,
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes,
    CASE day_of_week
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END AS weekday_order
FROM public.bike_trips
GROUP BY day_of_week, member_casual;



DROP VIEW IF EXISTS public.weekday_summary;

CREATE VIEW public.weekday_summary AS
SELECT
    day_of_week,
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes,
    CASE day_of_week
        WHEN 'Monday' THEN 1
        WHEN 'Tuesday' THEN 2
        WHEN 'Wednesday' THEN 3
        WHEN 'Thursday' THEN 4
        WHEN 'Friday' THEN 5
        WHEN 'Saturday' THEN 6
        WHEN 'Sunday' THEN 7
    END AS weekday_order
FROM public.bike_trips
GROUP BY day_of_week, member_casual;

CREATE OR REPLACE VIEW public.monthly_summary AS
SELECT
    DATE_TRUNC('month', started_at)::date AS ride_month,
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY
    DATE_TRUNC('month', started_at)::date,
    member_casual;

	CREATE OR REPLACE VIEW public.hourly_summary AS
SELECT
    start_hour,
    member_casual,
    COUNT(*) AS total_rides,
    ROUND(AVG(ride_length_minutes)::numeric, 2)
        AS avg_ride_minutes
FROM public.bike_trips
GROUP BY
    start_hour,
    member_casual
ORDER BY
    start_hour,
    member_casual;

	CREATE OR REPLACE VIEW public.duration_summary AS
SELECT
    CASE
        WHEN ride_length_minutes < 5 THEN '0-5'
        WHEN ride_length_minutes < 10 THEN '5-10'
        WHEN ride_length_minutes < 20 THEN '10-20'
        WHEN ride_length_minutes < 30 THEN '20-30'
        WHEN ride_length_minutes < 60 THEN '30-60'
        ELSE '60+'
    END AS duration_bucket,
    member_casual,
    COUNT(*) AS total_rides
FROM public.bike_trips
WHERE ride_length_minutes > 0
GROUP BY 1, 2;

DROP VIEW IF EXISTS public.duration_summary;

CREATE VIEW public.duration_summary AS
SELECT
    CASE
        WHEN ride_length_minutes < 5 THEN '0-5'
        WHEN ride_length_minutes < 10 THEN '5-10'
        WHEN ride_length_minutes < 20 THEN '10-20'
        WHEN ride_length_minutes < 30 THEN '20-30'
        WHEN ride_length_minutes < 60 THEN '30-60'
        ELSE '60+'
    END AS duration_bucket,
    CASE
        WHEN ride_length_minutes < 5 THEN 1
        WHEN ride_length_minutes < 10 THEN 2
        WHEN ride_length_minutes < 20 THEN 3
        WHEN ride_length_minutes < 30 THEN 4
        WHEN ride_length_minutes < 60 THEN 5
        ELSE 6
    END AS duration_order,
    member_casual,
    COUNT(*) AS total_rides
FROM public.bike_trips
WHERE ride_length_minutes > 0
GROUP BY 1, 2, 3;


SELECT
    rideable_type,
    member_casual,
    COUNT(*) AS total_rides
FROM customer
GROUP BY
    rideable_type,
    member_casual
ORDER BY
    rideable_type,
    member_casual;


SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_type = 'BASE TABLE'
AND table_schema NOT IN ('pg_catalog', 'information_schema')
ORDER BY table_schema, table_name;



SELECT
    rideable_type,
    member_casual,
    COUNT(*) AS total_rides
FROM public.bike_trips
GROUP BY
    rideable_type,
    member_casual
ORDER BY
    rideable_type,
    member_casual;