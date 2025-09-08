# Student Result Processing System

## Overview
This project implements a Student Result Processing System using Oracle SQL*Plus to manage student grades, semesters, courses, and GPA calculations. The system demonstrates relational database concepts, including normalized tables, constraints, triggers, window functions, and queries. It includes a trigger to automatically calculate grades and GPA points, ensuring accurate academic records.

## Features
- **Database Schema**: Four normalized tables (Students, Semesters, Courses, Grades) with primary and foreign key constraints.
- **GPA Calculation**: Trigger-based grade and GPA point assignment.
- **Queries**: Calculate student GPA, pass/fail statistics, student rankings, and semester summaries.
- **Triggers**: Auto-generate IDs and calculate GPA points.
- **Export**: Semester-wise result summary in CSV.
- **Enhancement**: Automatic GPA calculation and ranking using window functions.

## Files
- `student_results.sql`: Complete SQL script (schema, data, triggers, queries).
- `semester_report.csv`: Exported semester summary.

## Setup
1. Install Oracle Database with SQL*Plus.
2. Connect as SCOTT (e.g., `CONNECT SCOTT/TIGER`).
3. Grant privileges if needed:
   ```sql
   GRANT CREATE TABLE, CREATE SEQUENCE, CREATE TRIGGER TO SCOTT;
   ```
4. Run the script:
   ```sql
   @student_results.sql
   ```
5. Check output: `semester_report.csv`.

## Schema
- **Students**: student_id (PK), first_name, last_name, email (UNIQUE), phone
- **Semesters**: semester_id (PK), semester_name, year
- **Courses**: course_id (PK), course_code (UNIQUE), course_name, credits, semester_id (FK)
- **Grades**: grade_id (PK), student_id (FK), course_id (FK), semester_id (FK), marks, grade, gpa_points

## Triggers
- **students_trg, semesters_trg, courses_trg, grades_trg**: Auto-generate IDs.
- **calc_gpa_trg**: Assigns grades (A/B/C/D/F) and GPA points (4.00/3.00/2.00/1.00/0.00) based on marks.

## Queries
- **Student GPA**: Calculates weighted GPA for a student.
- **Pass/Fail Statistics**: Counts passed/failed subjects per semester.
- **Rank List**: Ranks students by GPA using `RANK()`.
- **Semester Summary**: Reports total students, failed subjects, and total subjects.

## Challenges
- **ORA-00979**: Fixed rank query with a CTE.
- **ORA-02291**: Ensured parent keys existed before inserts.
- **ORA-00955**: Dropped existing objects before creation.

## Future Improvements
- Add stored procedure for cumulative GPA.
- Query for at-risk students (GPA < 2.00).
- Build a Python/Java interface for user interaction.