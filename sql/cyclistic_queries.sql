---Ride length
select
  ride_id,
  started_at,
  ended_at,
  timestamp_diff(ended_at, started_at, HOUR) as ride_length
from
  `cyclistic-analysis-bigquery.cyclistic.cyclistic_rides`;

---Weekday name
select
  started_at,
  format_date('%A', DATE(started_at)) AS weekday_name
from
  `cyclistic-analysis-bigquery.cyclistic.cyclistic_rides`;

---Time of day buckets
SELECT
  started_at,
  CASE
    WHEN EXTRACT(HOUR FROM started_at) < 5 THEN "Night"
    WHEN EXTRACT(HOUR FROM started_at) < 12 THEN "Morning"
    WHEN EXTRACT(HOUR FROM started_at) < 17 THEN "Afternoon"
    WHEN EXTRACT(HOUR FROM started_at) < 21 THEN "Evening"
    ELSE "Night"
  END AS time_of_day
FROM
  `cyclistic-analysis-bigquery.cyclistic.cyclistic_rides`;

--Compared user behavior by averaging ride durations for casual riders and members.
select
  member_casual,
  avg(timestamp_diff(ended_at, started_at, second)) as AVERAGE_of_ride_length
from `cyclistic-analysis-bigquery.cyclistic.cyclistic_rides`
group by member_casual;

--Calculated average ride length by weekday.

select
  member_casual,
  format_date('%A', DATE(started_at)) AS weekday_name,
  avg(timestamp_diff(ended_at, started_at, second)) as AVERAGE_of_ride_length
from `cyclistic-analysis-bigquery.cyclistic.cyclistic_rides`
group by member_casual,weekday_name
order by member_casual;

--Counting ride_id day wise.
select
  format_date('%A', date(started_at)) as weekday_name,
  count(ride_id) as total_ride
from `cyclistic-analysis-bigquery.cyclistic.cyclistic_rides`
group by weekday_name
order by weekday_name;

--Counting ride_id by time of day (Morning, Afternoon, Evening, Night).
select
  CASE
    WHEN EXTRACT(HOUR FROM started_at) < 5 THEN "Night"
    WHEN EXTRACT(HOUR FROM started_at) < 12 THEN "Morning"
    WHEN EXTRACT(HOUR FROM started_at) < 17 THEN "Afternoon"
    WHEN EXTRACT(HOUR FROM started_at) < 21 THEN "Evening"
    ELSE "Night"
  END AS time_of_day,
  member_casual,
  count(ride_id) as total_ride
from `cyclistic-analysis-bigquery.cyclistic.cyclistic_rides`
group by time_of_day, member_casual
order by member_casual,total_ride;


