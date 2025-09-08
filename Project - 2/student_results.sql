SQL> CREATE SEQUENCE students_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE students_seq START WITH 1 INCREMENT BY 1
                *
ERROR at line 1:
ORA-00955: name is already used by an existing object


SQL> CREATE SEQUENCE semesters_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE semesters_seq START WITH 1 INCREMENT BY 1
                *
ERROR at line 1:
ORA-00955: name is already used by an existing object


SQL> CREATE TABLE Students (  2      student_id NUMBER PRIMARY KEY,  3      first_name VARCHAR2(50) 
NOT NULL,  4      last_name VARCHAR2(50) NOT NULL,  5      email VARCHAR2(100) UNIQUE NOT NULL,  6  
    phone VARCHAR2(15),  7      enrollment_date DATE DEFAULT SYSDATE  8  );
CREATE TABLE Students (  2      student_id NUMBER PRIMARY KEY,  3      first_name VARCHAR2(50) NOT NULL,  
                         *
ERROR at line 1:
ORA-00904: : invalid identifier


SQL> CREATE SEQUENCE courses_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE courses_seq START WITH 1 INCREMENT BY 1
                *
ERROR at line 1:
ORA-00955: name is already used by an existing object


SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Students (
  2        student_id NUMBER PRIMARY KEY,
  3        first_name VARCHAR2(50) NOT NULL,
  4        last_name VARCHAR2(50) NOT NULL,
  5        email VARCHAR2(100) UNIQUE NOT NULL,
  6        phone VARCHAR2(15),
  7        enrollment_date DATE DEFAULT SYSDATE
  8*   )
SQL> /
CREATE TABLE Students (
             *
ERROR at line 1:
ORA-00955: name is already used by an existing object


SQL> ED
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER students_trigger
  2    BEFORE INSERT ON Students
  3      FOR EACH ROW
  4      BEGIN
  5          SELECT students_seq.NEXTVAL INTO :NEW.student_id FROM dual;
  6      END;
  7*     /
SQL> /

Warning: Trigger created with compilation errors.

SQL> DROP TABLE Grades CASCADE CONSTRAINTS;

Table dropped.

SQL> DROP TABLE Courses CASCADE CONSTRAINTS;

Table dropped.

SQL> DROP TABLE Semesters CASCADE CONSTRAINTS;

Table dropped.

SQL> DROP TABLE Students CASCADE CONSTRAINTS;

Table dropped.

SQL> DROP SEQUENCE students_seq;

Sequence dropped.

SQL> DROP SEQUENCE semesters_seq;

Sequence dropped.

SQL> DROP SEQUENCE courses_seq;

Sequence dropped.

SQL> DROP SEQUENCE grades_seq;

Sequence dropped.

SQL> CREATE SEQUENCE students_seq START WITH 1 INCREMENT BY 1;

Sequence created.

SQL> CREATE SEQUENCE semesters_seq START WITH 1 INCREMENT BY 1;

Sequence created.

SQL> CREATE SEQUENCE courses_seq START WITH 1 INCREMENT BY 1;

Sequence created.

SQL> CREATE SEQUENCE grades_seq START WITH 1 INCREMENT BY 1;

Sequence created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Students (
  2          student_id NUMBER PRIMARY KEY,
  3          first_name VARCHAR2(50) NOT NULL,
  4          last_name VARCHAR2(50) NOT NULL,
  5          email VARCHAR2(100) UNIQUE NOT NULL,
  6          phone VARCHAR2(15)
  7*     );
SQL> /
    );
     *
ERROR at line 7:
ORA-00911: invalid character


SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Students (
  2          student_id NUMBER PRIMARY KEY,
  3          first_name VARCHAR2(50) NOT NULL,
  4          last_name VARCHAR2(50) NOT NULL,
  5          email VARCHAR2(100) UNIQUE NOT NULL,
  6          phone VARCHAR2(15)
  7*     )
SQL> /

Table created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER students_trg
  2     BEFORE INSERT ON Students
  3     FOR EACH ROW
  4     BEGIN
  5         SELECT students_seq.NEXTVAL INTO :NEW.student_id FROM dual;
  6     END;
  7*  /
SQL> /

Warning: Trigger created with compilation errors.

SQL> CREATE OR REPLACE TRIGGER students_trg  2  BEFORE INSERT ON Students  3  FOR EACH ROW  4  BEGIN
  5      SELECT students_seq.NEXTVAL INTO :NEW.student_id FROM dual;  6  END;  7  /
  2  

SQL> ED
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER students_trg
  2  BEFORE INSERT ON Students
  3  FOR EACH ROW
  4  BEGIN
  5  SELECT students_seq.NEXTVAL INTO :NEW.student_id FROM dual;
  6* END;
SQL> /

Trigger created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Semesters (
  2          semester_id NUMBER PRIMARY KEY,
  3          semester_name VARCHAR2(20) NOT NULL,
  4          year NUMBER NOT NULL
  5*    )
SQL> /

Table created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER semesters_trg
  2  BEFORE INSERT ON Semesters
  3  FOR EACH ROW
  4  BEGIN
  5  SELECT semesters_seq.NEXTVAL INTO :NEW.semester_id FROM dual;
  6* END;
SQL> /

Trigger created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Courses (
  2         course_id NUMBER PRIMARY KEY,
  3         course_code VARCHAR2(10) UNIQUE NOT NULL,
  4         course_name VARCHAR2(100) NOT NULL,
  5         credits NUMBER NOT NULL,
  6         semester_id NUMBER,
  7         CONSTRAINT fk_course_sem FOREIGN KEY (semester_id) REFERENCES Semesters(semester_id)
  8*    )
SQL> /

Table created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER courses_trg
  2  BEFORE INSERT ON Courses
  3  FOR EACH ROW
  4  BEGIN
  5  SELECT courses_seq.NEXTVAL INTO :NEW.course_id FROM dual;
  6* END;
SQL> /

Trigger created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Grades (
  2         grade_id NUMBER PRIMARY KEY,
  3         student_id NUMBER NOT NULL,
  4         course_id NUMBER NOT NULL,
  5         semester_id NUMBER NOT NULL,
  6         marks NUMBER(5,2),
  7         grade VARCHAR2(2) DEFAULT 'F',
  8         gpa_points NUMBER(3,2) DEFAULT 0.00,
  9         CONSTRAINT fk_grade_stud FOREIGN KEY (student_id) REFERENCES Students(student_id),
 10         CONSTRAINT fk_grade_course FOREIGN KEY (course_id) REFERENCES Courses(course_id),
 11         CONSTRAINT fk_grade_sem FOREIGN KEY (semester_id) REFERENCES Semesters(semester_id)
 12*    );
SQL> /
   );
    *
ERROR at line 12:
ORA-00911: invalid character


SQL> ED
Wrote file afiedt.buf

  1  CREATE TABLE Grades (
  2         grade_id NUMBER PRIMARY KEY,
  3         student_id NUMBER NOT NULL,
  4         course_id NUMBER NOT NULL,
  5         semester_id NUMBER NOT NULL,
  6         marks NUMBER(5,2),
  7         grade VARCHAR2(2) DEFAULT 'F',
  8         gpa_points NUMBER(3,2) DEFAULT 0.00,
  9         CONSTRAINT fk_grade_stud FOREIGN KEY (student_id) REFERENCES Students(student_id),
 10         CONSTRAINT fk_grade_course FOREIGN KEY (course_id) REFERENCES Courses(course_id),
 11         CONSTRAINT fk_grade_sem FOREIGN KEY (semester_id) REFERENCES Semesters(semester_id)
 12*    )
SQL> /

Table created.

SQL> ED
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER grades_trg
  2  BEFORE INSERT ON Grades
  3  FOR EACH ROW
  4  BEGIN
  5  SELECT grades_seq.NEXTVAL INTO :NEW.grade_id FROM dual;
  6* END;
SQL> /

Trigger created.

SQL> SELECT table_name FROM user_tables WHERE table_name IN ('STUDENTS', 'SEMESTERS', 'COURSES', 'GR
ADES');

TABLE_NAME
------------------------------
COURSES
GRADES
SEMESTERS
STUDENTS

SQL> DESCRIBE Students;
 Name                                                                                                                                                                   
 ---------------------------------------------------------------------------------------------------
 STUDENT_ID                                                                                                                                                             
 FIRST_NAME                                                                                                                                                             
 LAST_NAME                                                                                                                                                              
 EMAIL                                                                                                                                                                  
 PHONE                                                                                                                                                                  

SQL> COMMIT;

Commit complete.

SQL> ED
Wrote file afiedt.buf

  1  INSERT INTO Semesters (semester_name, year)
  2* VALUES ('Fall 2025', 2025)
SQL> 
SQL> INSERT INTO Semesters (semester_name, year)VALUES ('Fall 2025', 2025);

1 row created.

SQL> INSERT INTO Semesters (semester_name, year)VALUES ('Spring 2026', 2026);

1 row created.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Semesters;INSERT INTO Students (first_name, last_name, email, phone)VALUES ('Alic
e', 'Brown', 'alice.brown@email.com', '5551234567');
SELECT * FROM Semesters;INSERT INTO Students (first_name, last_name, email, phone)VALUES ('Alice', '
                       *
ERROR at line 1:
ORA-00911: invalid character


SQL> SELECT * FROM Semesters;

SEMESTER_ID SEMESTER_NAME              YEAR
----------- -------------------- ----------
          1 Fall 2025                  2025
          2 Spring 2026                2026

SQL> INSERT INTO Students (first_name, last_name, email, phone)VALUES ('Alice', 'Brown', 'alice.brow
n@email.com', '5551234567');

1 row created.

SQL> INSERT INTO Students (first_name, last_name, email, phone)VALUES ('Bob', 'White', 'bob.white@em
ail.com', '5559876543');

1 row created.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Students;

STUDENT_ID FIRST_NAME                                         LAST_NAME                                          EMAIL                                                  
---------- -------------------------------------------------- --------------------------------------
         1 Alice                                              Brown                                              alice.brown@email.com                                  
         2 Bob                                                White                                              bob.white@email.com                                    

SQL> INSERT INTO Courses (course_code, course_name, credits, semester_id)VALUES ('CS101', 'Programmi
ng Basics', 3, 1);

1 row created.

SQL> INSERT INTO Courses (course_code, course_name, credits, semester_id)VALUES ('MATH101', 'Calculu
s', 4, 1);

1 row created.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Courses;

 COURSE_ID COURSE_COD COURSE_NAME                                                                                             CREDITS SEMESTER_ID
---------- ---------- ------------------------------------------------------------------------------
         1 CS101      Programming Basics                                                                                            3           1
         2 MATH101    Calculus                                                                                                      4           1

SQL> INSERT INTO Grades (student_id, course_id, semester_id, marks)VALUES (1, 1, 1, 88.00);

1 row created.

SQL> INSERT INTO Grades (student_id, course_id, semester_id, marks)VALUES (1, 2, 1, 75.00);

1 row created.

SQL> INSERT INTO Grades (student_id, course_id, semester_id, marks)VALUES (2, 1, 1, 62.00);

1 row created.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Grades;

  GRADE_ID STUDENT_ID  COURSE_ID SEMESTER_ID      MARKS GR GPA_POINTS
---------- ---------- ---------- ----------- ---------- -- ----------
         1          1          1           1         88 F           0
         2          1          2           1         75 F           0
         3          2          1           1         62 F           0

SQL> SELECT s.first_name, s.last_name, sem.semester_name,ROUND(SUM(g.gpa_points * c.credits) / SUM(c
.credits), 2) AS semester_gpaFROM Students s, Grades g, Courses c, Semesters semWHERE s.student_id =
 g.student_idAND g.course_id = c.course_idAND g.semester_id = sem.semester_idAND s.student_id = 1AND
 sem.semester_id = 1GROUP BY s.first_name, s.last_name, sem.semester_name;
SELECT s.first_name, s.last_name, sem.semester_name,ROUND(SUM(g.gpa_points * c.credits) / SUM(c.cred
                                                                                                    
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> ED
Wrote file afiedt.buf

  1  SELECT s.first_name, s.last_name, sem.semester_name,
  2  ROUND(SUM(g.gpa_points * c.credits) / SUM(c.credits), 2) AS semester_gpa
  3  FROM Students s, Grades g, Courses c, Semesters sem
  4  WHERE s.student_id = g.student_id
  5  AND g.course_id = c.course_id
  6  AND g.semester_id = sem.semester_id
  7  AND s.student_id = 1
  8  AND sem.semester_id = 1
  9* GROUP BY s.first_name, s.last_name, sem.semester_name
SQL> /

FIRST_NAME                                         LAST_NAME                                          SEMESTER_NAME        SEMESTER_GPA
-------------------------------------------------- -------------------------------------------------
Alice                                              Brown                                              Fall 2025                       0

SQL> ED
Wrote file afiedt.buf

  1  SELECT sem.semester_name,
  2  COUNT(CASE WHEN g.grade != 'F' THEN 1 END) AS passed_subjects,
  3  COUNT(CASE WHEN g.grade = 'F' THEN 1 END) AS failed_subjects
  4  FROM Semesters sem, Grades g
  5  WHERE sem.semester_id = g.semester_id
  6  AND sem.semester_id = 1
  7* GROUP BY sem.semester_name
SQL> ED
Wrote file afiedt.buf

  1  SELECT sem.semester_name,
  2  COUNT(CASE WHEN g.grade != 'F' THEN 1 END) AS passed_subjects,
  3  COUNT(CASE WHEN g.grade = 'F' THEN 1 END) AS failed_subjects
  4  FROM Semesters sem, Grades g
  5  WHERE sem.semester_id = g.semester_id
  6  AND sem.semester_id = 1
  7* GROUP BY sem.semester_name
SQL> /

SEMESTER_NAME        PASSED_SUBJECTS FAILED_SUBJECTS
-------------------- --------------- ---------------
Fall 2025                          0               3

SQL> ED
Wrote file afiedt.buf

  1  SELECT s.first_name, s.last_name, sem.semester_name,
  2  ROUND(SUM(g.gpa_points * c.credits) / SUM(c.credits), 2) AS semester_gpa,
  3  RANK() OVER (PARTITION BY sem.semester_id ORDER BY SUM(g.gpa_points * c.credits) / SUM(c.credit
  4  FROM Students s, Grades g, Courses c, Semesters sem
  5  WHERE s.student_id = g.student_id
  6  AND g.course_id = c.course_id
  7  AND g.semester_id = sem.semester_id
  8  AND sem.semester_id = 1
  9  GROUP BY s.student_id, s.first_name, s.last_name, sem.semester_name
 10* ORDER BY semester_gpa DESC
SQL> /
RANK() OVER (PARTITION BY sem.semester_id ORDER BY SUM(g.gpa_points * c.credits) / SUM(c.credits) DE
                          *
ERROR at line 3:
ORA-00979: not a GROUP BY expression


SQL> ED
Wrote file afiedt.buf

  1  SELECT s.first_name, s.last_name, sem.semester_name,
  2  ROUND(SUM(g.gpa_points * c.credits) / SUM(c.credits), 2) AS semester_gpa,
  3  RANK() OVER (PARTITION BY sem.semester_id ORDER BY SUM(g.gpa_points * c.credits) / SUM(c.credit
  4  FROM Students s, Grades g, Courses c, Semesters sem
  5  WHERE s.student_id = g.student_id
  6  AND g.course_id = c.course_id
  7  AND g.semester_id = sem.semester_id
  8  AND sem.semester_id = 1
  9  GROUP BY s.student_id, s.first_name, s.last_name, sem.semester_name
 10* ORDER BY semester_gpa DESC
SQL> /
RANK() OVER (PARTITION BY sem.semester_id ORDER BY SUM(g.gpa_points * c.credits) / SUM(c.credits) DE
                          *
ERROR at line 3:
ORA-00979: not a GROUP BY expression


SQL> ED
Wrote file afiedt.buf

  1  WITH gpa_calc AS (
  2      SELECT s.student_id, s.first_name, s.last_name, sem.semester_name, sem.semester_id,
  3      ROUND(SUM(g.gpa_points * c.credits) / SUM(c.credits), 2) AS semester_gpa
  4      FROM Students s, Grades g, Courses c, Semesters sem
  5      WHERE s.student_id = g.student_id
  6      AND g.course_id = c.course_id
  7      AND g.semester_id = sem.semester_id
  8      AND sem.semester_id = 1
  9      GROUP BY s.student_id, s.first_name, s.last_name, sem.semester_name, sem.semester_id
 10  )
 11  SELECT first_name, last_name, semester_name, semester_gpa,
 12  RANK() OVER (PARTITION BY semester_id ORDER BY semester_gpa DESC) AS rank
 13  FROM gpa_calc
 14* ORDER BY semester_gpa DESC
SQL> /

FIRST_NAME                                         LAST_NAME                                          SEMESTER_NAME        SEMESTER_GPA       RANK
-------------------------------------------------- -------------------------------------------------
Alice                                              Brown                                              Fall 2025                       0          1
Bob                                                White                                              Fall 2025                       0          1

SQL> 
SQL> COMMIT;

Commit complete.

SQL> ED
Wrote file afiedt.buf

  1  CREATE OR REPLACE TRIGGER calc_gpa_trg
  2  BEFORE INSERT OR UPDATE ON Grades
  3  FOR EACH ROW
  4  BEGIN
  5  IF :NEW.marks >= 90 THEN
  6  :NEW.grade := 'A';
  7  :NEW.gpa_points := 4.00;
  8  ELSIF :NEW.marks >= 80 THEN
  9  :NEW.grade := 'B';
 10  :NEW.gpa_points := 3.00;
 11  ELSIF :NEW.marks >= 70 THEN
 12  :NEW.grade := 'C';
 13  :NEW.gpa_points := 2.00;
 14  ELSIF :NEW.marks >= 60 THEN
 15  :NEW.grade := 'D';
 16  :NEW.gpa_points := 1.00;
 17  ELSE
 18  :NEW.grade := 'F';
 19  :NEW.gpa_points := 0.00;
 20  END IF;
 21* END;
SQL> /

Trigger created.

SQL> CREATE OR REPLACE TRIGGER calc_gpa_trgBEFORE INSERT OR UPDATE ON GradesFOR EACH ROWBEGINIF :NEW
.marks >= 90 THEN:NEW.grade := 'A';:NEW.gpa_points := 4.00;ELSIF :NEW.marks >= 80 THEN:NEW.grade := 
'B';:NEW.gpa_points := 3.00;ELSIF :NEW.marks >= 70 THEN:NEW.grade := 'C';:NEW.gpa_points := 2.00;ELS
IF :NEW.marks >= 60 THEN:NEW.grade := 'D';:NEW.gpa_points := 1.00;ELSE:NEW.grade := 'F';:NEW.gpa_poi
nts := 0.00;END IF;END;/
  2  
  3  

SQL> 

SQL> CREATE OR REPLACE TRIGGER calc_gpa_trgBEFORE INSERT OR UPDATE ON GradesFOR EACH ROWBEGINIF :NEW
.marks >= 90 THEN:NEW.grade := 'A';:NEW.gpa_points := 4.00;ELSIF :NEW.marks >= 80 THEN:NEW.grade := 
'B';:NEW.gpa_points := 3.00;ELSIF :NEW.marks >= 70 THEN:NEW.grade := 'C';:NEW.gpa_points := 2.00;ELS
IF :NEW.marks >= 60 THEN:NEW.grade := 'D';:NEW.gpa_points := 1.00;ELSE:NEW.grade := 'F';:NEW.gpa_poi
nts := 0.00;END IF;END;/

SQL> INSERT INTO Grades (student_id, course_id, semester_id, marks)VALUES (1, 1, 1, 88.00);

1 row created.

SQL> INSERT INTO Grades (student_id, course_id, semester_id, marks)VALUES (1, 2, 1, 75.00);

1 row created.

SQL> INSERT INTO Grades (student_id, course_id, semester_id, marks)VALUES (2, 1, 1, 62.00);

1 row created.

SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Grades;

  GRADE_ID STUDENT_ID  COURSE_ID SEMESTER_ID      MARKS GR GPA_POINTS
---------- ---------- ---------- ----------- ---------- -- ----------
         1          1          1           1         88 F           0
         2          1          2           1         75 F           0
         3          2          1           1         62 F           0
         4          1          1           1         88 B           3
         5          1          2           1         75 C           2
         6          2          1           1         62 D           1

6 rows selected.

SQL> ED
Wrote file afiedt.buf

  1  SELECT s.first_name, s.last_name, sem.semester_name,
  2  ROUND(SUM(g.gpa_points * c.credits) / SUM(c.credits), 2) AS semester_gpa
  3  FROM Students s, Grades g, Courses c, Semesters sem
  4  WHERE s.student_id = g.student_id
  5  AND g.course_id = c.course_id
  6  AND g.semester_id = sem.semester_id
  7  AND s.student_id = 1
  8  AND sem.semester_id = 1
  9* GROUP BY s.first_name, s.last_name, sem.semester_name
SQL> /

FIRST_NAME                                         LAST_NAME                                          SEMESTER_NAME        SEMESTER_GPA
-------------------------------------------------- -------------------------------------------------
Alice                                              Brown                                              Fall 2025                    1.21

SQL> SELECT sem.semester_name,COUNT(DISTINCT g.student_id) AS total_students,COUNT(CASE WHEN g.grade
 = 'F' THEN 1 END) AS failed_subjects,COUNT(g.grade_id) AS total_subjectsFROM Semesters sem, Grades 
gWHERE sem.semester_id = g.semester_idAND sem.semester_id = 1GROUP BY sem.semester_name;
SELECT sem.semester_name,COUNT(DISTINCT g.student_id) AS total_students,COUNT(CASE WHEN g.grade = 'F
                                                                                                    
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> ED
Wrote file afiedt.buf

  1  SELECT sem.semester_name,
  2  COUNT(DISTINCT g.student_id) AS total_students,
  3  COUNT(CASE WHEN g.grade = 'F' THEN 1 END) AS failed_subjects,
  4  COUNT(g.grade_id) AS total_subjects
  5  FROM Semesters sem, Grades g
  6  WHERE sem.semester_id = g.semester_id
  7  AND sem.semester_id = 1
  8* GROUP BY sem.semester_name
SQL> /

SEMESTER_NAME        TOTAL_STUDENTS FAILED_SUBJECTS TOTAL_SUBJECTS
-------------------- -------------- --------------- --------------
Fall 2025                         2               3              6

SQL> ED
Wrote file afiedt.buf

  1  SELECT sem.semester_name,
  2  COUNT(DISTINCT g.student_id) AS total_students,
  3  COUNT(CASE WHEN g.grade = 'F' THEN 1 END) AS failed_subjects,
  4  COUNT(g.grade_id) AS total_subjects
  5  FROM Semesters sem, Grades g
  6  WHERE sem.semester_id = g.semester_id
  7  AND sem.semester_id = 1
  8* GROUP BY sem.semester_name
SQL> /

SEMESTER_NAME        TOTAL_STUDENTS FAILED_SUBJECTS TOTAL_SUBJECTS
-------------------- -------------- --------------- --------------
Fall 2025                         2               3              6

SQL> SPOOL semester_report.csv
SQL> SPOOL OFF;
SQL> COMMIT;

Commit complete.

SQL> SELECT * FROM Semesters;

SEMESTER_ID SEMESTER_NAME              YEAR
----------- -------------------- ----------
          1 Fall 2025                  2025
          2 Spring 2026                2026

SQL> SELECT * FROM Students;

STUDENT_ID FIRST_NAME                                         LAST_NAME                                          EMAIL                                                  
---------- -------------------------------------------------- --------------------------------------
         1 Alice                                              Brown                                              alice.brown@email.com                                  
         2 Bob                                                White                                              bob.white@email.com                                    

SQL> SELECT * FROM Students;

STUDENT_ID FIRST_NAME                                         LAST_NAME                                          EMAIL                                                  
---------- -------------------------------------------------- --------------------------------------
         1 Alice                                              Brown                                              alice.brown@email.com                                  
         2 Bob                                                White                                              bob.white@email.com                                    

SQL> -- Drop existing objects
SQL> SELECT * FROM Grades;

  GRADE_ID STUDENT_ID  COURSE_ID SEMESTER_ID      MARKS GR GPA_POINTS
---------- ---------- ---------- ----------- ---------- -- ----------
         1          1          1           1         88 F           0
         2          1          2           1         75 F           0
         3          2          1           1         62 F           0
         4          1          1           1         88 B           3
         5          1          2           1         75 C           2
         6          2          1           1         62 D           1

6 rows selected.

SQL> SELECT * FROM COURCES;
SELECT * FROM COURCES
              *
ERROR at line 1:
ORA-00942: table or view does not exist


SQL> SELECT * FROM COURSES;

 COURSE_ID COURSE_COD COURSE_NAME                                                                                             CREDITS SEMESTER_ID
---------- ---------- ------------------------------------------------------------------------------
         1 CS101      Programming Basics                                                                                            3           1
         2 MATH101    Calculus                                                                                                      4           1

SQL> SELECT s.first_name, s.last_name, sem.semester_name,ROUND(SUM(g.gpa_points * c.credits) / SUM(c
.credits), 2) AS semester_gpaFROM Students s, Grades g, Courses c, Semesters semWHERE s.student_id =
 g.student_id  AND g.course_id = c.course_id  AND g.semester_id = sem.semester_id  AND s.student_id 
= 1  AND sem.semester_id = 1GROUP BY s.first_name, s.last_name, sem.semester_name;
SELECT s.first_name, s.last_name, sem.semester_name,ROUND(SUM(g.gpa_points * c.credits) / SUM(c.cred
                                                                                                    
ERROR at line 1:
ORA-00923: FROM keyword not found where expected


SQL> ED
Wrote file afiedt.buf

  1  SELECT s.first_name, s.last_name, sem.semester_name,
  2  ROUND(SUM(g.gpa_points * c.credits) / SUM(c.credits), 2) AS semester_gpa
  3  FROM Students s, Grades g, Courses c, Semesters sem
  4  WHERE s.student_id = g.student_id
  5    AND g.course_id = c.course_id
  6    AND g.semester_id = sem.semester_id
  7    AND s.student_id = 1
  8    AND sem.semester_id = 1
  9* GROUP BY s.first_name, s.last_name, sem.semester_name
SQL> /

FIRST_NAME                                         LAST_NAME                                          SEMESTER_NAME        SEMESTER_GPA
-------------------------------------------------- -------------------------------------------------
Alice                                              Brown                                              Fall 2025                    1.21

SQL> COMMIT;

Commit complete.
