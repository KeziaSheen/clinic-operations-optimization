-- Healthcare Clinic Operations - SQL Analysis Queries
-- Day 3: Business Metrics

-- Query 1: Overall Performance

SELECT 
    COUNT(*) as total_visits,
    ROUND(AVG(wait_time_minutes), 1) as avg_wait_time,
    ROUND(AVG(satisfaction_score), 2) as avg_satisfaction,
    ROUND(AVG(appointment_duration_minutes), 1) as avg_duration
FROM clinic_visits


-- Query 2: Wait Time Categories

SELECT 
    wait_time_category,
    COUNT(*) as visits,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM clinic_visits), 1) as percentage
FROM clinic_visits
GROUP BY wait_time_category
ORDER BY visits DESC


-- Query 3: Performance by Day

SELECT 
    day_of_week,
    COUNT(*) as visits,
    ROUND(AVG(wait_time_minutes), 1) as avg_wait_time,
    ROUND(AVG(satisfaction_score), 2) as avg_satisfaction
FROM clinic_visits
GROUP BY day_of_week
ORDER BY avg_wait_time DESC


-- Query 4: Peak Hours Analysis

SELECT 
    scheduled_hour,
    COUNT(*) as visits,
    ROUND(AVG(wait_time_minutes), 1) as avg_wait_time,
    ROUND(AVG(satisfaction_score), 2) as avg_satisfaction
FROM clinic_visits
GROUP BY scheduled_hour
ORDER BY visits DESC


-- Query 5: Doctor Efficiency

SELECT 
    doctor_name,
    doctor_experience,
    COUNT(*) as patients_seen,
    ROUND(AVG(wait_time_minutes), 1) as avg_wait_time,
    ROUND(AVG(appointment_duration_minutes), 1) as avg_duration,
    ROUND(AVG(satisfaction_score), 2) as avg_satisfaction
FROM clinic_visits
GROUP BY doctor_name, doctor_experience
ORDER BY avg_wait_time ASC


-- Query 6: Appointment Types

SELECT 
    appointment_type,
    COUNT(*) as visits,
    ROUND(AVG(wait_time_minutes), 1) as avg_wait_time,
    ROUND(AVG(appointment_duration_minutes), 1) as avg_duration,
    ROUND(AVG(satisfaction_score), 2) as avg_satisfaction
FROM clinic_visits
GROUP BY appointment_type
ORDER BY visits DESC


-- Query 7: Satisfaction by Wait Time

SELECT 
    CASE 
        WHEN wait_time_minutes <= 10 THEN '0-10 min'
        WHEN wait_time_minutes <= 20 THEN '11-20 min'
        WHEN wait_time_minutes <= 30 THEN '21-30 min'
        WHEN wait_time_minutes <= 45 THEN '31-45 min'
        ELSE '45+ min'
    END as wait_range,
    COUNT(*) as visits,
    ROUND(AVG(satisfaction_score), 2) as avg_satisfaction
FROM clinic_visits
GROUP BY wait_range
ORDER BY avg_satisfaction DESC


-- Query 8: Low Satisfaction Analysis

SELECT 
    COUNT(*) as low_satisfaction_visits,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM clinic_visits), 1) as percentage,
    ROUND(AVG(wait_time_minutes), 1) as avg_wait_time
FROM clinic_visits
WHERE satisfaction_score < 3


-- Query 9: Peak vs Non-Peak

SELECT 
    CASE WHEN is_peak_hour = 1 THEN 'Peak Hours' ELSE 'Non-Peak Hours' END as time_period,
    COUNT(*) as visits,
    ROUND(AVG(wait_time_minutes), 1) as avg_wait_time,
    ROUND(AVG(satisfaction_score), 2) as avg_satisfaction
FROM clinic_visits
GROUP BY is_peak_hour


-- Query 10: Monthly Trends

SELECT 
    month,
    COUNT(*) as visits,
    ROUND(AVG(wait_time_minutes), 1) as avg_wait_time,
    ROUND(AVG(satisfaction_score), 2) as avg_satisfaction
FROM clinic_visits
GROUP BY month
ORDER BY visits DESC

