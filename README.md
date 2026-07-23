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
