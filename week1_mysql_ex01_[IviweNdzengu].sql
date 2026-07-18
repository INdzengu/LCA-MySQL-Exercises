CREATE DATABASE IF NOT EXISTS edutrack_sa;

USE edutrack_sa;

CREATE TABLE facilitators (
    facilitator_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20)
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    duration_weeks INT NOT NULL,
    facilitator_id INT,
    -- Establishes the relationship linking a course to its facilitator
    FOREIGN KEY (facilitator_id) REFERENCES facilitators(facilitator_id)
);

CREATE TABLE trainees (
    trainee_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    province VARCHAR(50) NOT NULL,
    -- Automatically records when the trainee record was added
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enrolments (
    enrolment_id INT AUTO_INCREMENT PRIMARY KEY,
    trainee_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolment_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    -- Automatically tracks the creation time of the record
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    -- Foreign key constraints ensuring valid data linkage
    FOREIGN KEY (trainee_id) REFERENCES trainees(trainee_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    -- Stretch Goal: Constraint ensuring only specific status values are accepted
    CONSTRAINT chk_status CHECK (status IN ('Active', 'Completed', 'Withdrawn'))
);

INSERT INTO facilitators (first_name, last_name, email, phone) VALUES
('Thabo', 'Mokoena', 'thabo.mokoena@edutrack.co.za', '0821112223'),
('Sarah', 'Smith', 'sarah.smith@edutrack.co.za', '0834445556'),
('Sipho', 'Khumalo', 'sipho.khumalo@edutrack.co.za', '0847778889'),
('Lara', 'van der Merwe', 'lara.vdm@edutrack.co.za', '0812223334');

INSERT INTO courses (course_name, duration_weeks, facilitator_id) VALUES
('Introduction to MySQL', 4, 1),
('Backend Development with Node.js', 8, 2),
('Web UI Basics', 6, 3),
('Systems Analysis', 5, 4);

INSERT INTO trainees (first_name, last_name, email, province) VALUES
('Lindiwe', 'Nkosi', 'lindiwe.nkosi@gmail.com', 'Gauteng'),
('Zola', 'Dlamini', 'zola.d@yahoo.com', 'Western Cape'),
('Bongani', 'Ndlovu', 'bongani.n@outlook.com', 'KwaZulu-Natal'),
('Chantel', 'Williams', 'chantel.w@gmail.com', 'Gauteng');

INSERT INTO enrolments (trainee_id, course_id, enrolment_date, status) VALUES
(1, 1, '2026-01-15', 'Active'),
(2, 2, '2026-01-10', 'Completed'),
(3, 3, '2026-01-20', 'Active'),
(4, 1, '2026-01-15', 'Withdrawn');

SELECT * FROM facilitators;
SELECT * FROM courses;
SELECT * FROM trainees;
SELECT * FROM enrolments;

SELECT first_name, last_name, province 
FROM trainees 
WHERE province = 'Gauteng';