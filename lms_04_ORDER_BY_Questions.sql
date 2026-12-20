/* =====================================================================
   04. ORDER BY
   Sort with ASC (default) / DESC, by one or more columns, by an alias, by a column not shown
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE lms;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] Show all departments in alphabetical order of DeptName. Show DeptCode and DeptName.
--     Table: Departments
SELECT DEPTCODE, DEPTNAME FROM DEPARTMENTS ORDER BY DEPTNAME 

-- Q2. [Simple] Show the teachers from the highest salary to the lowest. Show FirstName, Designation and Salary.
--     Table: Teachers
SELECT FIRSTNAME,DESIGNATION,SALARY FROM TEACHERS ORDER BY SALARY DESC


-- Q3. [Simple] Show the students from Hubballi in alphabetical order of FirstName.
--     Show FirstName and LastName.
--     Table: Students
SELECT FIRSTNAME,LASTNAME FROM STUDENTS WHERE CITY = 'HUBBALLI' ORDER BY FIRSTNAME ASC


-- Q4. [Simple] Show the teachers by JoiningDate, the earliest first. Show FirstName and JoiningDate.
--     Table: Teachers
SELECT FIRSTNAME,JOININGDATE FROM TEACHERS ORDER BY JOININGDATE ASC

-- Q5. [Medium] Show the students by department (DeptId), and inside each department by CGPA, highest first.
--     Show DeptId, FirstName and CGPA.
--     Table: Students
SELECT DEPTID,FIRSTNAME,CGPA FROM STUDENTS ORDER BY DEPTID ,CGPA DESC

-- Q6. [Medium] Show the Active students of the 2025 batch sorted by LastName, then FirstName.
--     Table: Students
SELECT * FROM STUDENTS WHERE ADMISSIONYEAR = 2025 AND STATUS = 'ACTIVE' ORDER BY LASTNAME,FIRSTNAME

-- Q7. [Medium] Show the teachers sorted by Designation A to Z, and inside each designation by
--     ExperienceYears, highest first. Show Designation, FirstName and ExperienceYears.
--     Table: Teachers
SELECT DESIGNATION,FIRSTNAME,EXPERIENCEYEARS FROM TEACHERS ORDER BY DESIGNATION,EXPERIENCEYEARS DESC

-- Q8. [Complex] Show each teacher's FirstName and yearly salary (Salary x 12) in a column called AnnualSalary,
--     sorted by AnnualSalary, highest first. Use the alias in ORDER BY.
--     Table: Teachers
SELECT FIRSTNAME, SALARY * 12 AS ANNUALSALARY FROM TEACHERS ORDER BY ANNUALSALARY DESC 

-- Q9. [Complex] Sort all students by CGPA, lowest first. Why do the first-year students appear at the top?
--     Then change the query so that only students who have a CGPA are shown.
--     Table: Students
SELECT * FROM STUDENTS ORDER BY CGPA ASC
SELECT * FROM STUDENTS WHERE CGPA IS NOT NULL ORDER BY CGPA ASC

-- Q10. [Complex] Show only FirstName, LastName and City of students, sorted by State A to Z, then City A to Z,
--      then CGPA highest first. (State and CGPA are used for sorting but not shown.)
--      Table: Students
SELECT FIRSTNAME,LASTNAME,CITY FROM STUDENTS ORDER BY STATE ASC,CITY ASC,CGPA DESC


/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show the students sorted by LastName, A to Z. Show LastName and FirstName.
--      Table: Students
SELECT LASTNAME, FIRSTNAME FROM STUDENTS ORDER BY LASTNAME ASC

-- HW2. [Simple] Show the teachers sorted by ExperienceYears, highest first. Show FirstName and ExperienceYears.
--      Table: Teachers
SELECT FIRSTNAME,EXPERIENCEYEARS FROM TEACHERS ORDER BY EXPERIENCEYEARS DESC

-- HW3. [Simple] Show the departments sorted by EstablishedYear, the oldest first. Show DeptCode and EstablishedYear.
--      Table: Departments
SELECT DEPTCODE,ESTABLISHEDYEAR FROM DEPARTMENTS ORDER BY ESTABLISHEDYEAR ASC

-- HW4. [Simple] Show the Inactive students sorted by FirstName. Show FirstName, LastName and Status.
--      Table: Students
SELECT FIRSTNAME,LASTNAME,STATUS FROM STUDENTS WHERE STATUS = 'INACTIVE' ORDER BY FIRSTNAME ASC

-- HW5. [Simple] Show the students from Belagavi sorted by CGPA, highest first. Show FirstName and CGPA.
--      Table: Students
SELECT FIRSTNAME,CGPA FROM STUDENTS WHERE CITY = 'BELAGAVI' ORDER BY CGPA DESC

-- HW6. [Medium] Show the students sorted by City, then FirstName. Show City and FirstName.
--      Table: Students
SELECT CITY,FIRSTNAME FROM STUDENTS ORDER BY CITY, FIRSTNAME

-- HW7. [Medium] Show the teachers sorted by DeptId, then Salary, highest first. Show DeptId, FirstName and Salary.
--      Table: Teachers
SELECT DEPTID, FIRSTNAME, SALARY FROM TEACHERS ORDER BY DEPTID, SALARY DESC

-- HW8. [Medium] Show the students sorted by AdmissionYear, newest batch first, then by StudentId.
--      Show StudentId, FirstName and AdmissionYear.
--      Table: Students
SELECT STUDENTID,FIRSTNAME,ADMISSIONYEAR FROM STUDENTS ORDER BY ADMISSIONYEAR DESC, STUDENTID ASC

-- HW9. [Medium] Show the female students from Bengaluru sorted by CGPA, highest first. Show FirstName and CGPA.
--      Table: Students
SELECT FIRSTNAME,CGPA FROM STUDENTS WHERE GENDER = 'F' AND CITY = 'BENGALURU' ORDER BY CGPA DESC

-- HW10. [Medium] Show the students who have backlogs, sorted by Backlogs (most first), then CGPA (lowest first).
--       Show FirstName, Backlogs and CGPA.
--       Table: Students
SELECT FIRSTNAME, BACKLOGS, CGPA FROM STUDENTS WHERE BACKLOGS != 0 ORDER BY BACKLOGS DESC, CGPA ASC


-- HW11. [Medium] Show each teacher's full name in a column called TeacherName, sorted by TeacherName.
--       Use the alias in ORDER BY.
--       Table: Teachers
SELECT FIRSTNAME+' '+LASTNAME AS TEACHERNAME FROM TEACHERS ORDER BY TEACHERNAME

-- HW12. [Medium] Show the students sorted by AdmissionType, then FeesPaid, highest first.
--       Show AdmissionType, FirstName and FeesPaid.
--       Table: Students
SELECT ADMISSIONTYPE,FIRSTNAME,FEESPAID FROM STUDENTS ORDER BY ADMISSIONTYPE, FEESPAID DESC

-- HW13. [Medium] Show the teachers who joined after 2010, sorted by JoiningDate, newest first.
--       Show FirstName and JoiningDate.
--       Table: Teachers
SELECT FIRSTNAME, JOININGDATE FROM TEACHERS WHERE JOININGDATE > '2010-01-01' ORDER BY JOININGDATE DESC
SELECT FIRSTNAME, JOININGDATE FROM TEACHERS WHERE YEAR(JOININGDATE) > 2010 ORDER BY JOININGDATE DESC

-- HW14. [Medium] Show the departments sorted by Block, then DeptCode. Show Block and DeptCode.
--       Table: Departments
SELECT BLOCK, DEPTCODE FROM DEPARTMENTS ORDER BY BLOCK, DEPTCODE

-- HW15. [Medium] Show the ISE students (DeptId 2) sorted by Gender, then FirstName. Show Gender and FirstName.
--       Table: Students
SELECT GENDER, FIRSTNAME FROM STUDENTS WHERE DEPTID = 2 ORDER BY GENDER, FIRSTNAME

-- HW16. [Complex] Show each teacher's FirstName, Salary, and the salary after a 10% raise in a column called
--       NewSalary, sorted by NewSalary, highest first.
--       Table: Teachers
SELECT FIRSTNAME, SALARY, SALARY * 1.1 AS NEWSALARY FROM TEACHERS ORDER BY NEWSALARY DESC

-- HW17. [Complex] Show the students from outside Karnataka sorted by State A to Z, then CGPA highest first,
--       then FirstName A to Z. Show State, FirstName and CGPA.
--       Table: Students
SELECT STATE, FIRSTNAME, CGPA FROM STUDENTS WHERE STATE != 'KARNATAKA' ORDER BY STATE ASC, CGPA DESC, FIRSTNAME

-- HW18. [Complex] Show only FirstName and City of students, sorted by DateOfBirth, the youngest first.
--       (DateOfBirth is used for sorting but not shown.)
--       Table: Students
SELECT FIRSTNAME, CITY FROM STUDENTS ORDER BY DATEOFBIRTH DESC

-- HW19. [Complex] Show each student's FirstName, LastName and GraduationYear (AdmissionYear + 4),
--       sorted by GraduationYear, then LastName.
--       Table: Students
SELECT FIRSTNAME, LASTNAME, ADMISSIONYEAR + 4 AS GRADUATIONYEAR FROM STUDENTS ORDER BY GRADUATIONYEAR, LASTNAME

-- HW20. [Complex] Sort all students by CGPA, highest first. Where do the first-year students (no CGPA) appear now?
--       Compare with the lowest-first order. Show FirstName and CGPA.
--       Table: Students
SELECT * FROM STUDENTS ORDER BY CGPA DESC
SELECT FIRSTNAME, CGPA FROM STUDENTS ORDER BY CGPA DESC 

