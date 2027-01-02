-- Database: MySQL | Source: Students, Performance, Placements | Output: 03_SQL_Dashboard_Ready_Data

CREATE DATABASE IF NOT EXISTS upgrad;
USE upgrad;

CREATE TABLE IF NOT EXISTS students (
student_id VARCHAR(10) PRIMARY KEY,
student_name VARCHAR(80),
gender VARCHAR(10),
age INT,
city VARCHAR(40),
qualification VARCHAR(20),
course VARCHAR(40),
enrollment_date DATE,
batch VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS performance (
student_id VARCHAR(10) PRIMARY KEY,
attendance_pct DECIMAL(5,1),
avg_practice_score DECIMAL(5,1),
assignments_submitted INT,
mock_interviews_attended INT,
video_hours DECIMAL(6,1),
doubt_sessions INT,
FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE IF NOT EXISTS placements (
student_id VARCHAR(10) PRIMARY KEY,
placement_status VARCHAR(12),
company VARCHAR(60),
job_role VARCHAR(60),
package_lpa DECIMAL(5,1),
placement_date DATE,
FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Load the clean CSV files

-- Row counts
SELECT 'students' AS table_name, COUNT(*) AS row_count FROM students
UNION ALL SELECT 'performance', COUNT(*) FROM performance
UNION ALL SELECT 'placements', COUNT(*) FROM placements;

-- Join the three tables
CREATE OR REPLACE VIEW `03_SQL_Dashboard_Ready_Data` AS
SELECT s.*,
p.attendance_pct, p.avg_practice_score, p.assignments_submitted,
p.mock_interviews_attended, p.video_hours, p.doubt_sessions,
l.placement_status, l.company, l.job_role, l.package_lpa, l.placement_date,
CASE WHEN l.placement_status = 'Placed' THEN 1 ELSE 0 END AS is_placed,
CASE
    WHEN p.attendance_pct IS NULL THEN 'Unknown'
    WHEN p.attendance_pct < 60 THEN '1. Below 60%'
    WHEN p.attendance_pct < 75 THEN '2. 60-74%'
    WHEN p.attendance_pct < 90 THEN '3. 75-89%'
    ELSE '4. 90%+'
END AS attendance_band,
CASE
    WHEN p.avg_practice_score IS NULL THEN 'Unknown'
    WHEN p.avg_practice_score < 50 THEN '1. Below 50'
    WHEN p.avg_practice_score < 65 THEN '2. 50-64'
    WHEN p.avg_practice_score < 80 THEN '3. 65-79'
    ELSE '4. 80+'
END AS score_band,
CASE
    WHEN p.mock_interviews_attended IS NULL THEN 'Unknown'
    WHEN p.mock_interviews_attended = 0 THEN '0 mocks'
    WHEN p.mock_interviews_attended <= 2 THEN '1-2 mocks'
    ELSE '3-5 mocks'
END AS mock_band,
CASE WHEN p.attendance_pct < 65 AND p.avg_practice_score < 60 THEN 1 ELSE 0 END AS at_risk_flag,
DATEDIFF(l.placement_date, s.enrollment_date) AS days_enrol_to_placement
FROM students s
JOIN performance p ON p.student_id = s.student_id
JOIN placements l ON l.student_id = s.student_id;

SELECT * FROM `03_SQL_Dashboard_Ready_Data` LIMIT 10;


-- Q1. What are the overall placement rate, average package, attendance and practice score?
SELECT COUNT(*) AS total_students,
SUM(is_placed) AS students_placed,
ROUND(100.0 * SUM(is_placed) / COUNT(*), 1) AS placement_rate,
ROUND(AVG(package_lpa), 2) AS avg_package,
ROUND(AVG(attendance_pct), 1) AS avg_attendance,
ROUND(AVG(avg_practice_score), 1) AS avg_score
FROM `03_SQL_Dashboard_Ready_Data`;

-- Q2. Which courses have the highest placement rate?
SELECT course, COUNT(*) AS students, SUM(is_placed) AS placed,
ROUND(100.0 * SUM(is_placed) / COUNT(*), 1) AS placement_rate,
ROUND(AVG(package_lpa), 2) AS avg_package
FROM `03_SQL_Dashboard_Ready_Data`
GROUP BY course
ORDER BY placement_rate DESC;

-- Q3. Does attendance affect placement?
SELECT attendance_band, COUNT(*) AS students,
ROUND(100.0 * SUM(is_placed) / COUNT(*), 1) AS placement_rate
FROM `03_SQL_Dashboard_Ready_Data`
GROUP BY attendance_band
ORDER BY attendance_band;

-- Q4. How do placed and not placed students differ in attendance, scores and mock interviews?
SELECT placement_status, COUNT(*) AS students,
ROUND(AVG(attendance_pct), 1) AS avg_attendance,
ROUND(AVG(avg_practice_score), 1) AS avg_score,
ROUND(AVG(mock_interviews_attended), 2) AS avg_mocks
FROM `03_SQL_Dashboard_Ready_Data`
GROUP BY placement_status;

-- Q5. Which courses have a placement rate below the overall rate?
SELECT course, ROUND(100.0 * SUM(is_placed) / COUNT(*), 1) AS placement_rate
FROM `03_SQL_Dashboard_Ready_Data`
GROUP BY course
HAVING SUM(is_placed) / COUNT(*) < (SELECT AVG(is_placed) FROM `03_SQL_Dashboard_Ready_Data`)
ORDER BY placement_rate;

-- Q6. Which are the top 10 hiring companies?
SELECT company, COUNT(*) AS hires
FROM `03_SQL_Dashboard_Ready_Data`
WHERE is_placed = 1
GROUP BY company
ORDER BY hires DESC
LIMIT 10;

-- Q7. Who are the 10 highest paid placed students, with their course and company?
SELECT s.student_id, s.student_name, s.course, l.company, l.package_lpa
FROM students s
JOIN placements l ON l.student_id = s.student_id
WHERE l.package_lpa IS NOT NULL
ORDER BY l.package_lpa DESC
LIMIT 10;

-- Q8. Which at-risk students (low attendance and low scores) were not placed?
SELECT student_id, student_name, course, attendance_pct, avg_practice_score
FROM `03_SQL_Dashboard_Ready_Data`
WHERE at_risk_flag = 1 AND is_placed = 0
ORDER BY attendance_pct, student_id
LIMIT 10;
