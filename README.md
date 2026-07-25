# LCA MySQL Exercises

This repository contains my weekly database design and SQL development exercises completed during Course 2 (Backend Web Development) at Life Choices Academy. All work is implemented using MySQL Workbench.

## Repository Overview
* **Development Environment:** MySQL Workbench
* **Server Connection Port:** 3307
* **Database Engine:** MySQL 8.0+

---

## Completed Exercises

### Exercise 01: Database Design and Table Creation
* **Database Name:** `edutrack_sa`
* **Description:** Designed and implemented a 3NF normalised relational database system for a South African online learning platform called EduTrack SA.
* **Tables Created:**
  * `facilitators` – Stores facilitator contact details.
  * `courses` – Manages course names and durations linked to facilitators.
  * `trainees` – Tracks trainee demographic data across South African provinces.
  * `enrolments` – Connects trainees to courses with program status constraints.
* **Key Skills Applied:** DDL table design, 3NF normalisation, PRIMARY and FOREIGN KEY constraints, multi-row data insertion, and data verification scripts.

### Exercise 02: Querying, Sorting, and Filtering Data
* **Database Name:** `edutrack_sa`
* **Description:** Executed complex data queries to generate administrative reports for EduTrack SA by sorting, restricting, filtering, and summarizing data.
* **Key Skills Applied:** 
  * Sorting data using `ORDER BY` in ascending and descending order.
  * Restricting row counts using `LIMIT` and `OFFSET`.
  * Filtering string patterns with `WHERE` and `LIKE` wildcards (`%` and `_`).
  * Aggregating summary data using `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX`.
  * Grouping and filtering grouped summary sets using `GROUP BY` and `HAVING`.
* **File Submitted:** `week1_mysql_ex02_Iviwe.sql`

# Week 1 - Exercise 03: SQL Joins and Data Manipulation

## Overview
This repository contains the SQL solution for **Course 2 (Backend Web Development) - Week 1: Exercise 03**. The focus of this exercise is querying data across multiple tables in the `edutrack_sa` database using various `JOIN` operations, updating and deleting specific records, and writing complex queries combining grouping, filtering, and ordering.

---

## Project Structure
* **Database Target:** `edutrack_sa`
* **Port Configuration:** `3307` (MySQL Workbench local server connection)
* **File Name:** `week1_mysql_ex03_Iviwe.sql`

---

## Exercise Summary & Concepts Covered

### 1. Multi-Table INNER JOINs
* **Task 1:** Joins `enrolments`, `trainees`, and `courses` to list student names alongside course titles and enrolment dates.
* **Task 2:** Pairs courses with their respective instructors by joining `courses` and `facilitators`.

### 2. Outer Joins (LEFT & RIGHT)
* **Task 3 (LEFT JOIN):** Returns all trainees from the database, including those not currently enrolled in any course (returns `NULL` for course names).
* **Task 4 (RIGHT JOIN):** Returns all courses, including those currently without any registered trainees (returns `NULL` for trainee details).

### 3. Data Manipulation (DML)
* **Task 5 (UPDATE):** Modifies the province of a specific trainee using a precise `WHERE` clause.
* **Task 6 (UPDATE):** Updates an enrolment status to `'Completed'` based on the primary key `enrolment_id`.
* **Task 7 (DELETE):** Safely removes a cancelled enrolment record using `ORDER BY` and `LIMIT 1` to target only one row.

### 4. Advanced Aggregation & Filtering (Mini Challenge)
* **Task 8:** A single query that combines `INNER JOIN`, `WHERE`, `GROUP BY`, `HAVING`, and `ORDER BY` to filter active Western Cape enrolments, group them by course, filter for courses with more than 1 student, and order the results in descending order.

---

## How to Run

1. Open **MySQL Workbench** connected to port **3307**.
2. Run `USE edutrack_sa;` to select the database context.
3. Open and execute `week1_mysql_ex03_Iviwe.sql`.
* 
