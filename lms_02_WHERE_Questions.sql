/* =====================================================================
   02. WHERE
   One condition per query: =  <>  >  <  >=  <=  BETWEEN  IN  LIKE  IS NULL  IS NOT NULL
   Class questions : 10 (Simple, Medium, Complex)
   Homework        : 20 (5 Simple, 10 Medium, 5 Complex)
   Write your query below each question.
   ===================================================================== */

USE lms;
GO

/* ---------------------------------------------------------------------
   CLASS QUESTIONS
   --------------------------------------------------------------------- */

-- Q1. [Simple] The Chennai alumni association wants a list of students from Chennai.
--     Show FirstName, LastName and City.
--     Table: Students
SELECT FIRSTNAME,LASTNAME,CITY FROM STUDENTS WHERE CITY = 'CHENNAI'


-- Q2. [Simple] The accounts office wants to call every Inactive student.
--     Show FirstName, LastName, Phone and Status.
--     Table: Students
SELECT FIRSTNAME,LASTNAME,PHONE,STATUS FROM STUDENTS WHERE STATUS = 'INACTIVE'


-- Q3. [Simple] Which departments are located in Block C? Show DeptCode and DeptName.
--     Table: Departments
SELECT DEPTCODE,DEPTNAME FROM DEPARTMENTS WHERE BLOCK = 'C'


-- Q4. [Simple] Show the teachers who have more than 20 years of experience.
--     Show FirstName, LastName and ExperienceYears.
--     Table: Teachers
SELECT FIRSTNAME,LASTNAME,EXPERIENCEYEARS FROM TEACHERS WHERE EXPERIENCEYEARS > 20

-- Q5. [Medium] The scholarship committee looks at students with a CGPA from 9.0 to 9.5 (both included).
--     Show FirstName, LastName and CGPA. Use BETWEEN.
--     Table: Students
SELECT FIRSTNAME,LASTNAME,CGPA FROM STUDENTS WHERE CGPA >= 9.0 AND CGPA <= 9.5
SELECT FIRSTNAME,LASTNAME,CGPA FROM STUDENTS WHERE CGPA BETWEEN 9.0 AND 9.5



-- Q6. [Medium] The parent meeting for Maharashtra and Kerala families is on the same day.
--     Show FirstName, LastName and State of students from these two states. Use IN.
--     Table: Students
SELECT FIRSTNAME, LASTNAME ,STATE FROM STUDENTS WHERE STATE = 'MAHARASHTRA' OR STATE = 'KERALA'



-- Q7. [Medium] Show the students whose email ID contains the word nair.
--     Show FirstName, LastName and Email.
--     Table: Students
SELECT FIRSTNAME,LASTNAME,EMAIL FROM STUDENTS WHERE EMAIL LIKE '%NAIR%'



-- Q8. [Complex] Students without a phone number can't get SMS alerts. Show FirstName, LastName and Phone
--     for these students. Then try WHERE Phone = NULL. Why does it return no rows?
--     Table: Students
SELECT FIRSTNAME,LASTNAME,PHONE FROM STUDENTS WHERE PHONE IS NULL


-- Q9. [Complex] The fee team wants students who pay more than 1,00,000 per semester (FeesPaid / 2).
--     Show FirstName, FeesPaid and the semester amount in a column called FeesPerSemester.
--     Can you use the alias FeesPerSemester in the WHERE clause? Try it.
--     Table: Students
SELECT FIRSTNAME,FEESPAID,FEESPAID / 2 AS FEESPERSEMESTER FROM STUDENTS WHERE FEESPAID/2 > 100000


-- Q10. [Complex] Show the students whose first name has exactly 5 letters and starts with S
--      (for example: Sneha, Suhas). Show FirstName and LastName.
--      Table: Students
SELECT FIRSTNAME,LASTNAME FROM STUDENTS WHERE FIRSTNAME LIKE 's____' 

SELECT FIRSTNAME,LASTNAME FROM STUDENTS WHERE FIRSTNAME LIKE '____' --IT SHOWS THE STUDENTS FIRSTNAME WHICH HAVE 4 LETTERS



/* ---------------------------------------------------------------------
   HOMEWORK
   --------------------------------------------------------------------- */

-- HW1. [Simple] Show all students from Hyderabad.
--      Table: Students
SELECT * FROM STUDENTS WHERE CITY = 'HYDERABAD'


-- HW2. [Simple] Show the FirstName, LastName and Designation of every Associate Professor.
--      Table: Teachers
SELECT FIRSTNAME,LASTNAME,DESIGNATION FROM TEACHERS WHERE DESIGNATION = 'ASSOCIATE PROFESSOR'
SELECT * FROM TEACHERS

-- HW3. [Simple] Show the students admitted through the Management quota.
--      Show FirstName, LastName and AdmissionType.
--      Table: Students
SELECT FIRSTNAME,LASTNAME,ADMISSIONTYPE FROM STUDENTS WHERE ADMISSIONTYPE = 'MANAGEMENT'


-- HW4. [Simple] Show the departments established after 2010. Show DeptCode, DeptName and EstablishedYear.
--      Table: Departments
SELECT DEPTCODE,DEPTNAME,ESTABLISHEDYEAR FROM DEPARTMENTS WHERE ESTABLISHEDYEAR > 2010
SELECT * FROM DEPARTMENTS


-- HW5. [Simple] Show the FirstName, LastName and City of teachers who live in Kochi.
--      Table: Teachers
SELECT FIRSTNAME,LASTNAME,CITY FROM TEACHERS WHERE CITY = 'KOCHI'

-- HW6. [Medium] Show the students born before 1 June 2005. Show FirstName, LastName and DateOfBirth.
--      Table: Students
SELECT FIRSTNAME,LASTNAME,DATEOFBIRTH FROM STUDENTS WHERE DATEOFBIRTH < '2005-06-01'
SELECT * FROM STUDENTS


-- HW7. [Medium] Show the students whose CGPA is from 6 to 7 (both included). Show FirstName, LastName and CGPA.
--      Table: Students
SELECT FIRSTNAME,LASTNAME,CGPA FROM STUDENTS WHERE CGPA >= 6 AND CGPA <= 7
SELECT FIRSTNAME,LASTNAME,CGPA FROM STUDENTS WHERE CGPA BETWEEN 6 AND 7


-- HW8. [Medium] Show the teachers whose monthly salary is from 70,000 to 1,00,000 (both included).
--      Show FirstName, Designation and Salary.
--      Table: Teachers
SELECT FIRSTNAME,DESIGNATION,SALARY FROM TEACHERS WHERE SALARY BETWEEN 70000 AND 100000
SELECT * FROM TEACHERS


-- HW9. [Medium] The North Karnataka coordinator wants students from Hubballi, Belagavi or Mysuru.
--      Show FirstName, LastName and City. Use IN.
--      Table: Students
SELECT FIRSTNAME,LASTNAME,CITY FROM STUDENTS WHERE CITY IN ('Hubballi','Belagavi','Mysuru')

-- HW10. [Medium] Show the teachers who are the Principal or Visiting Faculty. Use IN.
--       Show FirstName, LastName and Designation.
--       Table: Teachers
SELECT FIRSTNAME,LASTNAME,DESIGNATION FROM TEACHERS WHERE DESIGNATION IN ('PRINCIPAL','VISITING FACULTY')


-- HW11. [Medium] Show the students whose last name starts with Sh (for example: Sharma, Shetty).
--       Show FirstName and LastName.
--       Table: Students
SELECT FIRSTNAME,LASTNAME FROM STUDENTS WHERE LASTNAME LIKE 'SH%'



-- HW12. [Medium] Show the teachers whose first name ends with the letter a (for example: Meena, Divya).
--       Table: Teachers
SELECT * FROM TEACHERS WHERE FIRSTNAME LIKE '%A'


-- HW13. [Medium] Some new students haven't been given a mentor yet. Show their FirstName, LastName and MentorId.
--       Table: Students
SELECT FIRSTNAME,LASTNAME,MENTORID FROM STUDENTS WHERE MENTORID IS NULL
SELECT * FROM STUDENTS 

-- HW14. [Medium] Show the teachers who don't belong to any department. Show FirstName, Designation and DeptId.
--       Table: Teachers
SELECT FIRSTNAME,DESIGNATION,DEPTID FROM TEACHERS WHERE DEPTID IS NULL

-- HW15. [Medium] Show the students who are from outside Karnataka. Use <>.
--       Show FirstName, LastName and State.
--       Table: Students
SELECT FIRSTNAME,LASTNAME,STATE FROM STUDENTS WHERE STATE NOT IN('KARNATAKA')
SELECT FIRSTNAME,LASTNAME,STATE FROM STUDENTS WHERE STATE <> 'KARNATAKA'


-- HW16. [Complex] Show the students who pay less than 5,000 a month (FeesPaid / 12).
--       Show FirstName, FeesPaid and the monthly amount in a column called MonthlyFee.
--       Table: Students
SELECT FIRSTNAME,FEESPAID,FEESPAID/12 AS MONTHLYFEE FROM STUDENTS WHERE FEESPAID/12 < 5000


-- HW17. [Complex] Show the students whose first name has exactly 4 letters (for example: Riya, Isha).
--       Table: Students
SELECT * FROM STUDENTS WHERE FIRSTNAME LIKE '____'


-- HW18. [Complex] HR wants to know which teachers would earn more than 2,00,000 a month after a 10% raise.
--       Show FirstName, Salary and the new salary in a column called NewSalary.
--       Table: Teachers
SELECT FIRSTNAME,SALARY,SALARY+SALARY*0.10 AS NEWSALARY FROM TEACHERS WHERE SALARY+SALARY*0.10 > 200000


-- HW19. [Complex] Show the students who will graduate in 2027 (AdmissionYear + 4).
--       Show FirstName, AdmissionYear and GraduationYear.
--       Table: Students
SELECT FIRSTNAME,ADMISSIONYEAR,ADMISSIONYEAR+4 AS GRADUATIONYEAR FROM STUDENTS WHERE ADMISSIONYEAR+4 = 2027

-- HW20. [Complex] Show the students whose last name has a as the SECOND letter (for example: Patil, Nair).
--       Table: Students
SELECT * FROM STUDENTS WHERE LASTNAME LIKE '_A%'