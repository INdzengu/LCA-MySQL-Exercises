USE edutrack_sa;


-- 1. TRAINEES TABLE
-- Filter trainees whose email ends with '.co.za', 
-- sort alphabetically by surname, and return the first 5 records.
SELECT * 
FROM trainees 
WHERE email LIKE '%.co.za'
ORDER BY last_name ASC 
LIMIT 5;

-- 2. COURSES TABLE

-- Filter courses containing 'Web' in their course name, 
-- sort from longest to shortest duration, and return the top 3 records.
SELECT * 
FROM courses  
ORDER BY duration_weeks DESC 
LIMIT 3;

-- 3. FACILITATORS TABLE

-- Filter facilitators whose first name starts with 'A', 
-- sort alphabetically by last name, skip the first record, and return the next 2.
SELECT * 
FROM facilitators 
WHERE first_name LIKE '%A%' 
ORDER BY last_name ASC 
LIMIT 2 OFFSET 1;

-- 4. ENROLMENTS TABLE
-- Filter enrolments with a status starting with 'Act' (e.g. 'Active'), 
-- sort by enrolment date from most recent to oldest, and return the top 3 records.
SELECT * 
FROM enrolments 
WHERE status LIKE 'Act%' 
ORDER BY enrolment_date DESC 
LIMIT 3;

-- Trainees: Count total number of registered trainees
SELECT COUNT(*) AS total_trainees 
FROM trainees;

-- Courses: Calculate total weeks, average duration, shortest, and longest course duration
SELECT 
    SUM(duration_weeks) AS total_weeks, 
    AVG(duration_weeks) AS average_weeks, 
    MIN(duration_weeks) AS shortest_course, 
    MAX(duration_weeks) AS longest_course 
FROM courses;

-- Enrolments: Count the total number of enrolments recorded
SELECT COUNT(*) AS total_enrolments 
FROM enrolments;

-- =================================================================
-- 5. GROUPING & FILTERING GROUPS (GROUP BY & HAVING)
-- =================================================================

-- Trainees: Group trainees by province to count how many trainees are in each province
SELECT 
    province, 
    COUNT(*) AS trainee_count 
FROM trainees 
GROUP BY province;

-- Trainees: Filter grouped provinces to show only those with more than 1 trainee
SELECT 
    province, 
    COUNT(*) AS trainee_count 
FROM trainees 
GROUP BY province 
HAVING COUNT(*) > 1;

-- Enrolments: Group enrolments by course ID to calculate total enrolments per course
SELECT 
    course_id, 
    COUNT(*) AS total_enrolments 
FROM enrolments 
GROUP BY course_id;

-- Enrolments: Filter grouped courses to show only courses that have more than 1 enrolment
SELECT 
    course_id, 
    COUNT(*) AS total_enrolments 
FROM enrolments 
GROUP BY course_id 
HAVING COUNT(*) > 1;

-- Courses: Group courses by facilitator ID and show facilitators with more than 1 assigned course
SELECT 
    facilitator_id, 
    COUNT(*) AS courses_facilitated 
FROM courses 
GROUP BY facilitator_id 
HAVING COUNT(*) > 0;