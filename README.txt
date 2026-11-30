DBMS-2 ORACLE PRACTICALS
Marwadi University – Faculty of Computer Applications
Subject: Database Management System - 2 (DBMS-2)
Subject Code: C05BC3301 | Semester: 3

CONTENTS
- 00_common_setup.sql
- Unit1_PL_SQL_Basics: 3 programs
- Unit2_Cursor_Management: 3 programs
- Unit3_Exception_Handling: 3 programs
- Unit4_Procedures_Functions: 3 programs
- Unit5_Triggers: 3 programs

HOW TO RUN
1. Open Oracle SQL Developer or SQL*Plus and connect to your Oracle schema.
2. Open and run 00_common_setup.sql FIRST. Run it only once for a fresh setup.
3. Run the practical .sql files in unit/serial-number order.
4. For scripts containing &SID, &STUD_ID or &DNO, enter the requested value when prompted.
5. In SQL Developer, use F5 (Run Script) so SET SERVEROUTPUT ON and DBMS_OUTPUT output are displayed.
6. Save screenshots of your actual execution output if your college submission requires them.

SAMPLE TEST VALUES
- Student ID: 1
- Staff ID: 101
- Department number: 10 (or 50 to test the not-found exception)
- Salary increase example: department 10, percentage 10

IMPORTANT NOTES
- The common setup creates sample STAFF and STUDENT_MARKS tables and the empty STAFF_BACKUP and NEWSTAFF tables.
- The sample setup is intended for a new practice schema. It drops/recreates these named tables, so do not run it if you have important tables with the same names.
- Practical 5.1 in the supplied question says to restrict users from accessing STAFF on weekends. The included conventional table trigger blocks INSERT, UPDATE and DELETE on weekends. A normal Oracle DML trigger does not intercept SELECT queries; restricting SELECT access requires a different security mechanism such as Oracle Virtual Private Database (VPD) or privileges.
- For Practical 5.3, the trigger stores the OLD values of the row in NEWSTAFF after an update, as specified in the question.
- Run each practical independently. Programs that update STAFF change the sample data; rerun the setup only if you want to reset the sample data (note that it drops and recreates the tables).

ACADEMIC SUBMISSION
Review the code, run it in your Oracle environment, and add your own execution screenshots/observations if required by your instructor. This ZIP contains source SQL scripts; it does not contain fabricated execution screenshots or a guarantee of acceptance by the college portal.
