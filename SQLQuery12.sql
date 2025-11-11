-- Create the database
CREATE DATABASE TechWellnessDB11;


-- Use the newly created database
USE TechWellnessDB11;


-- Create the TechUsage table
CREATE TABLE TechUsage (
    user_id INT PRIMARY KEY,
    age INT,
    gender VARCHAR(50),
    daily_screen_time_hours FLOAT,
    phone_usage_hours FLOAT,
    laptop_usage_hours FLOAT,
    tablet_usage_hours FLOAT,
    tv_usage_hours FLOAT,
    social_media_hours FLOAT,
    work_related_hours FLOAT,
    entertainment_hours FLOAT,
    gaming_hours FLOAT,
    sleep_duration_hours FLOAT,
    sleep_quality FLOAT,
    mood_rating FLOAT,
    stress_level INT,
    physical_activity_hours_per_week FLOAT,
    location_type VARCHAR(255),
    mental_health_score FLOAT,
    uses_wellness_apps BIT,
    eats_healthy BIT,
    caffeine_intake_mg_per_day FLOAT,
    weekly_anxiety_score FLOAT,
    weekly_depression_score FLOAT,
    mindfulness_minutes_per_day FLOAT
);
select * from Tech_Uses;


--Find the average physical activity hours grouped by gender.
SELECT 
    gender,
    AVG(physical_activity_hours_per_week) AS avg_activity_hours
FROM Tech_Uses
GROUP BY gender;

-- Query 1: Count users with poor sleep quality
SELECT COUNT(*) AS NumberOfUsersWithPoorSleep
FROM Tech_Uses
WHERE sleep_quality <= 5;

-- Query 2: Show the top 10 most stressed users
SELECT TOP 10 *
FROM Tech_Uses
ORDER BY stress_level DESC;


--Find the average depression score grouped by age group.
SELECT
    CASE
        WHEN age BETWEEN 18 AND 29 THEN '18-29 years'
        WHEN age BETWEEN 30 AND 39 THEN '30-39 years'
        WHEN age BETWEEN 40 AND 49 THEN '40-49 years'
        WHEN age BETWEEN 50 AND 59 THEN '50-59 years'
        WHEN age >= 60 THEN '60+ years'
        ELSE 'Under 18'
    END AS AgeGroup,
    AVG(weekly_depression_score) AS AverageDepressionScore
FROM
    Tech_Uses
GROUP BY
    CASE
        WHEN age BETWEEN 18 AND 29 THEN '18-29 years'
        WHEN age BETWEEN 30 AND 39 THEN '30-39 years'
        WHEN age BETWEEN 40 AND 49 THEN '40-49 years'
        WHEN age BETWEEN 50 AND 59 THEN '50-59 years'
        WHEN age >= 60 THEN '60+ years'
        ELSE 'Under 18'
    END
ORDER BY
    AgeGroup;


--Count how many users have weekly anxiety score ≥ 15.
SELECT
    COUNT(*) AS NumberOfUsersWithHighAnxiety
FROM
    Tech_Uses
WHERE
    weekly_anxiety_score >= 15;


--Show the average mindfulness minutes per day grouped by uses_wellness_apps.
SELECT
    uses_wellness_apps,
    AVG(mindfulness_minutes_per_day) AS AverageMindfulnessMinutes
FROM
    Tech_Uses
GROUP BY
    uses_wellness_apps;

--List the users with caffeine intake > 300 mg and sleep duration < 6 hours.
SELECT *
FROM Tech_Uses
WHERE
    caffeine_intake_mg_per_day > 300
    and sleep_duration_hours < 6;           --or use 

--List age groups where the average stress level is higher than the overall dataset average.
SELECT
    CASE
        WHEN age BETWEEN 18 AND 29 THEN '18-29 years'
        WHEN age BETWEEN 30 AND 39 THEN '30-39 years'
        WHEN age BETWEEN 40 AND 49 THEN '40-49 years'
        WHEN age BETWEEN 50 AND 59 THEN '50-59 years'
        WHEN age >= 60 THEN '60+ years'
        ELSE 'Under 18'
    END AS AgeGroup,
    AVG(stress_level) AS AverageStressLevel
FROM
    Tech_Uses
GROUP BY
    CASE
        WHEN age BETWEEN 18 AND 29 THEN '18-29 years'
        WHEN age BETWEEN 30 AND 39 THEN '30-39 years'
        WHEN age BETWEEN 40 AND 49 THEN '40-49 years'
        WHEN age BETWEEN 50 AND 59 THEN '50-59 years'
        WHEN age >= 60 THEN '60+ years'
        ELSE 'Under 18'
    END
HAVING
    AVG(stress_level) > (SELECT AVG(stress_level) FROM Tech_Uses);

--Find users who have both caffeine intake above 250 mg and weekly anxiety scores greater than 20.
SELECT
    user_id,
    caffeine_intake_mg_per_day,
    weekly_anxiety_score
FROM
    Tech_Uses
WHERE
    caffeine_intake_mg_per_day > 250 AND weekly_anxiety_score > 20;

    --NEW QUERY 1: Find the top 5 users with the highest Mental Health Score.
 SELECT TOP 5
 user_id,
 mental_health_score,
 stress_level,
 weekly_depression_score
 FROM 
Tech_Uses
 ORDER BY 
mental_health_score DESC;
--NEW QUERY 2: Find the user with the maximum combined usage hours (phone, laptop, tablet, tv).
 SELECT TOP 1
 user_id,
 (phone_usage_hours + laptop_usage_hours + tablet_usage_hours + 
tv_usage_hours) AS TotalUsageHours
 FROM 
Tech_Uses
 ORDER BY 
TotalUsageHours DESC;
----NEW QUERY 3: List users who have above average daily screen time AND below average sleep quality.
 SELECT
 user_id,
 daily_screen_time_hours,
 sleep_quality
 FROM 
Tech_Uses
 WHERE
 daily_screen_time_hours > (SELECT AVG(daily_screen_time_hours) FROM 
Tech_Uses)
 AND sleep_quality < (SELECT AVG(sleep_quality) FROM Tech_Uses)