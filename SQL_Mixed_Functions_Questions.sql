DROP DATABASE IF EXISTS all_functions1;
CREATE DATABASE all_functions1;
Use all_functions1;
CREATE TABLE Employees1 (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    BirthDate DATE,
    HireDate DATE,
    Salary DECIMAL(10, 2),
    DepartmentID INT
);

-- Insert some sample data into the table
INSERT INTO Employees1 (FirstName, LastName, BirthDate, HireDate, Salary, DepartmentID)
VALUES
('ajay', 'Kumar', '1998-01-15', '2010-06-01', 60000.28, 1),
('ashish', 'Tyagi', '1985-02-20', '2012-09-15', 75000.60, 2),
('sachin', 'Diskshit', '1979-03-10', '2011-04-20', 80000.01, 1),
('richa', 'Mittal', '1990-07-12', '2015-01-05', -70000.90, 3),
('aditi', 'Bhardwaz', '1988-11-30', '2013-10-10', 68000.10, 2);

Select * from employees1;

-- 1 Display the full name of each employee in the format (first_name last_name).
SELECT 
      employeeid,
      firstname,
      lastname,
      CONCAT(firstname, ' ', lastname) as fullname
FROM employees1;   

-- 2 Display each employee full name in the format: "Mr/Ms. LASTNAME, firstname"  (lastname in uppercase)
SELECT 
      employeeid,
      firstname,
      lastname,
      CONCAT('mr./ms.', UPPER(lastname), ' ', firstname) as modifiedname
FROM employees1;


-- 3 Write an SQL query to find the first name and last name of employees whose full name (firstname + space + lastname)
-- has more than 12 characters.
SELECT 
      employeeid,
      firstname,
      lastname,
      CONCAT(firstname,' ',lastname) as fullname
FROM employees1
WHERE CHAR_LENGTH(CONCAT(firstname,' ',lastname)) > 12;

-- 4 Write an SQL query to display the first and last names of employees where the byte length of their first name is greater than 5.

SELECT 
      employeeid,
      firstname,
      lastname
FROM employees1
WHERE LENGTH(firstname) > 5;

-- 5 Write an SQL query to display the first names of all employees after replacing the letter 'A'  '@'.
SELECT 
      employeeid,
      firstname,
      lastname,
      REPLACE(firstname, 'a', '@')as fullname
FROM employees1;

-- 6 Write an SQL query to display the first 3 characters of each employee's last name.
SELECT 
      employeeid,
      firstname,
      lastname,
      SUBSTRING(lastname, 1, 3) AS first3
FROM employees1;

-- 7 Write an SQL query to display the first two characters and last two characters of each employee's first name in separate columns.

SELECT 
      employeeid,
      firstname,
      lastname,
      LEFT(firstname, 2) as lname,
      RIGHT(firstname, 2) as lastname
FROM employees1;

-- 9 Write an SQL query to display the first names of employees that ontaind letter 'i' also show the position of first
-- occurence of 'i' in their name

SELECT 
      employeeid,
      firstname,
      lastname,
      LOCATE('i', firstname) as position
FROM employees1
WHERE LOCATE('i', firstname) > 0;

 -- this give employees name who does not have 'i' in their firstname
 
 SELECT 
      employeeid,
      firstname,
      lastname,
      LOCATE('i', firstname) as position
FROM employees1;


-- 10 Write an SQL query to display each employee's first name in all uppercase and last name in all lowercase.

SELECT 
      employeeid,
      firstname,
      lastname,
	  UPPER(firstname) as uppername,
      LOWER(lastname) as lowername
FROM employees1;

SET sql_safe_updates = 0;

-- 11 The first name column has unwanted spaces at the beginning and end. Write SQL query to remove those spaces and display cleaned names.

-- but we have added '@' instead of just space for more understanding by updating the table
UPDATE employees1
SET firstname = CONCAT('@',firstname,'@');

SELECT * FROM employees1;

SELECT firstname, lastname,
TRIM('@' from firstname) as trimming_done
FROM employees1; 

SELECT 
    TRIM(BOTH '@' FROM TRIM(firstname)) AS cleaned_first_name
FROM employees1;

-- to remove the space or '@' we added in our table update the table with @ removed from leading and trailing
UPDATE employees1
SET firstname = TRIM('@' FROM firstname);

-- 12 The first name column contains extra spaces at both ends. Items required to show the original name, 
-- name after removing only leading spaces, name after removing only trailing spaces. Also use aliases for clarity.

SELECT 
firstname,
LTRIM(firstname) as no_leading_spaces,
RTRIM(firstname) as no_trailing_spaces
FROM employees1;

-- 13 Write an SQL query to display each employee's original salary 
-- and the salary rounded to the nearest whole number and rounded to one decimal place.
SELECT 
firstname,
salary,
ROUND(salary) as roundedsalary,
ROUND(salary, 1) as round_to_onedecimal_plce
FROM employees1;

-- 14 You have a table employees1 with columns: employee first name and salary.
-- Write a query to display:
-- 1. firstname of employees
-- 2. Original salary
-- 3. Salary rounded up to the next integer (CEIL)
-- 4. Salary rounded down to the nearest integer (FLOOR)

SELECT 
firstname,
salary as originalsalary,
CEIL(salary) as ceilsalary,
FLOOR(salary) as floorsalary
FROM employees1;

-- 15 Write an SQL query to display each employees original salary and its absolute (positive) value using the ABS() function.
SELECT 
firstname,
salary,
ABS(salary) as absolute_salary
FROM employees1;

-- 16 Write an SQL query to display 
-- each employee's first name, salary, and the remainder, when their salary is divided by 1000 using the MOD() function.
SELECT 
firstname,
salary,
MOD(salary,1000) as salary_remainder
FROM employees1;

-- 17 Write an SQL query to display each employee's first name and the square of their salary using the POWER() function.
SELECT 
firstname,
salary,
POWER(salary, 2) as salarysquared
FROM employees1;


-- 18 Write an SQL query to display each employee’s full name along with the current date, time, and full timestamp.
SELECT 
  CONCAT(first_name, ' ', lastname) AS full_name,
  CURRENT_DATE() AS today_date,
  CURRENT_TIME() AS current_time,
  NOW() AS full_timestamp
FROM employees1;

-- 19 Write an SQL query to display each employee’s birth year, month, and day using date functions.
-- or
-- Write a query to extract year, month, and day from a birthdate column.

SELECT 
firstname,
salary,
birthdate,
YEAR(birthdate) as birth_year,
MONTH(birthdate) as birth_month,
DAY(birthdate) as dayof_birth
FROM employees1;

-- 20 Write an SQL query to calculate the working period of each employee in days.
SELECT 
firstname,
salary,
CURRENT_DATE() as currdate,
hiredate,
DATEDIFF(CURRENT_DATE(), hiredate) as working_period_in_days
FROM employees1;

-- 21 Write an SQL query to add and subtract multiple time intervals (year, month, day, hour, minute, second) to/from the employee hiredate.

SELECT 
firstname,
salary,
hiredate,
DATE_ADD(hiredate, INTERVAL 1 YEAR) as add_one_year,            -- adding interval to hiredate
DATE_ADD(hiredate, INTERVAL 2 MONTH) as add_month_to_hiredate,
DATE_ADD(hiredate, INTERVAL 10 DAY) as add_dayto_hiredate,
DATE_ADD(hiredate, INTERVAL 3 HOUR) as add_hours_to_hiredate,
DATE_ADD(hiredate, INTERVAL 15 MINUTE) as add_minutes_hiredate,
DATE_ADD(hiredate, INTERVAL 3 SECOND) as add_seconds_to_hiredate,
DATE_SUB(hiredate, INTERVAL 1 YEAR) as sub_one_year,              -- subtracting interval from hiredate
DATE_SUB(hiredate, INTERVAL 2 MONTH) as sub_month_to_hiredate,
DATE_SUB(hiredate, INTERVAL 10 DAY) as sub_dayto_hiredate,
DATE_SUB(hiredate, INTERVAL 3 HOUR) as sub_hours_to_hiredate,
DATE_SUB(hiredate, INTERVAL 15 MINUTE) as sub_minutes_hiredate,
DATE_SUB(hiredate, INTERVAL 3 SECOND) as sub_seconds_to_hiredate
FROM employees1;

-- 22 Write an SQL query to extract the year, month, and day from each employee’s hiredate using the EXTRACT() function.
SELECT 
firstname,
salary,
hiredate,
EXTRACT(year from hiredate) as ex_one_year_from_hiredate,
EXTRACT(month from hiredate) as ex_day_from_hiredate,
EXTRACT(day from hiredate) as ex_day_from_hiredate
FROM employees1;

-- 23 Write a query to display the current timestamp and extract only the date from it.

SELECT 
	 firstname,
     lastname,
     NOW() as currenttimestamp,
     DATE(NOW()) as only_date
FROM employees1;     

-- 24  Write a query to display the month name and day name of each employee’s hiredate.

SELECT 
      firstname,
      salary,
	  CURRENT_DATE() as currdate,
      hiredate,
      MONTHNAME(hiredate) as monthname,
      DAYNAME(hiredate) as dayname
FROM employees1;

-- for conditional and null handling functions
-- Create the table
CREATE TABLE students1 (
id INT PRIMARY KEY,
name VARCHAR(50),
score INT,
remarks VARCHAR(100)
);

-- Insert the given data
INSERT INTO students1 (id, name, score, remarks) VALUES
(1, 'Riya', 85, NULL),
(2, 'Aman', 40, 'Good try'),
(3, 'Priya', NULL, NULL),
(4, 'Suresh', 55, NULL),
(5, 'Sneha', 85, 'Excellent');

-- Check inserted data
SELECT * FROM students1;

-- 25 
/*
Write an SQL query to display each student’s name, score, and an assigned grade based on the following conditions:
If the score is 80 or above, assign 'Grade A'
If the score is between 50 and 79, assign 'Grade B'
If the score is below 50, assign 'Grade C'
If the score is NULL, display 'No Score'
*/

SELECT 
    name,
    score,
    CASE
        WHEN score >= 80 THEN 'Grade A'
        WHEN score BETWEEN 50 AND 79 THEN 'Grade B'
        WHEN score < 50 THEN 'Grade C'
        WHEN score IS NULL THEN 'No Score'
    END AS assigned_grade
FROM students1;

-- 26 Display each student's name and show pass if the score is 50 or more, otherwise fail. If score is none, show absent.
-- both ways are correct (with when or with else)

SELECT 
    name,
    CASE
        WHEN score >= 50 THEN 'Pass'
        WHEN score < 50 THEN 'Fail'
        WHEN score IS NULL THEN 'Absent'
    END AS result_status
FROM students1;


SELECT 
    name,
    CASE
        WHEN score >= 50 THEN 'Pass'
        WHEN score < 50 THEN 'Fail'
        ELSE 'Absent'
    END AS result_status
FROM students1;

-- 27 Write a query to display student name, school, and show path if score is greater than or equal to 50, 
-- otherwise fail, using the if function.
SELECT 
    name,
    score,
    IF(score >= 50, 'Pass', 'Fail') AS result_status
FROM students1;

-- 28 Display student name and a custom message:
-- if score is NULL 'absent'
--  else, 'present', using IF() function.

SELECT 
    name,
    IF(score IS NULL, 'Absent', 'Present') AS attendance_status
FROM students1;

-- 29 Replace NULL scores with 0 Display each student’s name and score, but if the score is NULL, show 0 instead.
SELECT 
    name,
    COALESCE(score, 0) AS final_score
FROM students1;

-- 30 Show remarks or a default message
-- Display each student’s name and remarks. If remarks are NULL, show “No remarks”.
SELECT 
    name,
    COALESCE(remarks, 'No remarks') AS remarks_status
FROM students1;

-- 31 Show the student name, score, and the column that returns NULL if score is 85, otherwise returns SCORE.
/*
SQL NULLIF Function
Definition: NULLIF compares two expressions.
If the two values are equal, it returns NULL.
If they are not equal, it returns the first value.
*/

SELECT 
    name,
    score,
    NULLIF(score, 85) AS score_check
FROM students1;

-- 32 Write a query to display the names and remarks of students where remarks is not null.
SELECT 
    name,
    remarks
FROM students1
WHERE remarks IS NOT NULL;

-- 33 Write a query to count how many students have a null score.
SELECT 
    COUNT(*) AS null_score_count
FROM students1
WHERE score IS NULL;



-- EMPLOYEES1 DATASET + CAST, CONVERT, STR_TO_DATE, DATE_FORMAT DEMONSTRATION
-- =========================================================

DROP TABLE IF EXISTS Employees11;

-- Create Employees1 table
CREATE TABLE Employees11 (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    BirthDate DATE,
    HireDate DATE,
    Salary DECIMAL(10, 2),
    DepartmentID INT
);

-- Insert sample data
INSERT INTO Employees11 (FirstName, LastName, BirthDate, HireDate, Salary, DepartmentID)
VALUES
('Ajay', 'Kumar', '1998-01-15', '2010-06-01', 60000.28, 1),
('Ashish', 'Tyagi', '1985-02-20', '2012-09-15', 75000.60, 2),
('Sachin', 'Dixit', '1979-03-10', '2011-04-20', 80000.01, 1),
('Richa', 'Mittal', '1990-07-12', '2015-01-05', 70000.90, 3),
('Aditi', 'Bhardwaj', '1988-11-30', '2013-10-10', 68000.10, 2),
('Rohit', 'Sharma', '1994-05-22', '2019-07-19', 72000.50, 3),
('Priya', 'Singh', '1996-11-05', '2021-09-23', 56000.00, 1),
('Vikas', 'Mehta', '1980-04-02', '2008-02-11', 95000.75, 4),
('Neha', 'Rao', '1992-03-14', '2020-10-25', 63000.20, 4),
('Deepak', 'Patel', '1999-08-19', '2023-05-15', 40000.00, 2),
('Sunita', 'Verma', '1983-12-22', '2007-11-28', 105000.00, 4),
('Ankit', 'Gupta', '1990-09-30', '2018-03-10', 67000.00, 1),
('Meena', 'Chopra', '1987-06-18', '2016-02-05', 89000.50, 3),
('Rahul', 'Nair', '1993-01-09', '2020-01-22', 64000.40, 2),
('Tanya', 'Kaur', '1997-12-01', '2024-04-17', 52000.00, 4);

-- View data
SELECT * FROM Employees11;


-- =========================================================
-- SQL DATA TYPE CONVERSION & DATE FORMATTING FUNCTIONS
-- Topics: CAST(), CONVERT(), STR_TO_DATE(), DATE_FORMAT()
-- =========================================================
-- write table name with all query if showing field error
-- Each section contains:
--   Function Description
--   Syntax Explanation
--   Example Queries
--   Interview-Style Questions
-- =========================================================


-- =========================================================
-- 1️ CAST() FUNCTION
-- =========================================================
-- 🔸 DESCRIPTION:
-- CAST() is used to convert a value from one data type to another.
-- It follows the SQL standard and works across most databases.
-- Useful for converting numeric → integer, string → date, or date → string.
--
-- 🔸 SYNTAX:
-- CAST(expression AS data_type)
--
-- 🔸 COMMON DATA TYPES:
-- SIGNED (integer), DECIMAL, CHAR, DATE, DATETIME
--
-- 🔸 EXPLANATION:
-- CAST() temporarily changes how SQL reads the data, not how it’s stored.
-- For example, a decimal 75000.60 can be CAST to integer 75000 for reporting.
--
-- 🔸 ANALOGY:
-- Think of CAST like reading glasses — it changes how you see the data,
-- not how it’s stored in the table.

-- Example 1: Convert decimal to integer
SELECT CAST(75000.60 AS SIGNED) AS RoundedSalary;

-- Example 2: Convert date to string
SELECT CAST('2025-10-28' AS CHAR) AS DateAsString;

-- Example 3: Convert string number to integer
SELECT CAST('500' AS SIGNED) + 100 AS ConvertedSum;

-- =========================================================
-- INTERVIEW QUESTIONS (CAST)
-- =========================================================
-- Q34: Convert salary 68000.99 into integer using CAST.
SELECT CAST(68000.99 AS SIGNED) AS SalaryAsInt;

-- Q35: Convert string '2024-03-15' into CHAR and concatenate with text.
SELECT CONCAT('Date is ', CAST('2024-03-15' AS CHAR)) AS Full_Text;

-- Q36: What happens if you CAST('ABC' AS SIGNED)?
-- (Answer: It returns 0 because 'ABC' cannot be converted to a number.)
SELECT CAST('ABC' AS SIGNED) AS Result;


-- =========================================================
-- 🔹 2️ CONVERT() FUNCTION
-- =========================================================
-- 🔸 DESCRIPTION:
-- CONVERT() is MySQL’s alternative to CAST().
-- It performs the same operation — converts data from one type to another.
-- The key difference: CONVERT() is MySQL-specific and allows optional syntax for character sets.
--
-- 🔸 SYNTAX:
-- CONVERT(expression, data_type)
--
-- 🔸 EXPLANATION:
-- Both CAST() and CONVERT() give identical results in numeric/date conversions.
-- However, CAST is standard SQL, and CONVERT has MySQL-specific behavior.
--
-- 🔸 ANALOGY:
-- CAST() = international format converter
-- CONVERT() = MySQL’s local converter (same result, different accent)

-- Example 1: Convert decimal to integer
SELECT CONVERT(75000.60, SIGNED) AS RoundedSalary;

-- Example 2: Convert date to string
SELECT CONVERT('2025-10-28', CHAR) AS DateAsString;

-- Example 3: Convert string number to integer and add
SELECT CONVERT('400', SIGNED) + 100 AS ConvertedSum;

-- =========================================================
-- INTERVIEW QUESTIONS (CONVERT)
-- =========================================================
-- Q37: Convert decimal 95000.45 to integer using CONVERT.
SELECT CONVERT(95000.45, SIGNED) AS SalaryAsInt;

-- Q38: Convert string '2025-01-01' to CHAR and add prefix 'Date:'.
SELECT CONCAT('Date: ', CONVERT('2025-01-01', CHAR)) AS Full_Text;

-- Q39: What’s the difference between CAST() and CONVERT()?
-- (Answer: Functionally same; CAST is SQL-standard, CONVERT is MySQL-specific.)


-- =========================================================
-- 🔹 3️ STR_TO_DATE() FUNCTION
-- =========================================================
-- 🔸 DESCRIPTION:
-- STR_TO_DATE() converts a string (text) into a proper DATE or DATETIME value.
-- It requires a specific date format pattern to tell MySQL how to interpret the string.
--
-- 🔸 SYNTAX:
-- STR_TO_DATE(string, format)
--
-- 🔸 COMMON FORMAT SYMBOLS:
-- %d → Day (01-31)
-- %m → Month (01-12)
-- %b → Abbreviated month name (Jan, Feb)
-- %Y → 4-digit year
-- %y → 2-digit year
-- %H → Hour (00-23)
-- %i → Minutes
-- %s → Seconds
--
-- 🔸 EXPLANATION:
-- STR_TO_DATE('15/08/2024', '%d/%m/%Y') converts the text into 2024-08-15
-- It’s mainly used when importing data from CSV or user input stored as text.
--
-- 🔸 ANALOGY:
-- It’s like decoding a secret message — you must know the exact pattern.

-- Example 1: Convert string to date
SELECT STR_TO_DATE('15-08-2024', '%d-%m-%Y') AS ProperDate;

-- Example 2: Convert different format (month/day/year)
SELECT STR_TO_DATE('12/31/2023', '%m/%d/%Y') AS ProperDate;

-- Example 3: Convert date + time string
SELECT STR_TO_DATE('28-10-2025 14:30:00', '%d-%m-%Y %H:%i:%s') AS DateTimeValue;

-- =========================================================
-- INTERVIEW QUESTIONS (STR_TO_DATE)
-- =========================================================
-- Q40: Convert '2024/05/15' into proper date format.
SELECT STR_TO_DATE('2024/05/15', '%Y/%m/%d') AS FormattedDate;

-- Q41: Convert '03-11-2023 22:15:00' to DATETIME.
SELECT STR_TO_DATE('03-11-2023 22:15:00', '%d-%m-%Y %H:%i:%s') AS DateTimeConverted;

-- Q42: What happens if the format pattern doesn’t match?
-- (Answer: It returns NULL.)
SELECT STR_TO_DATE('15/08/2024', '%Y-%m-%d') AS WrongPattern;


-- =========================================================
-- 🔹 4️ DATE_FORMAT() FUNCTION
-- =========================================================
-- 🔸 DESCRIPTION:
-- DATE_FORMAT() converts a DATE or DATETIME value into a formatted string.
-- It’s the opposite of STR_TO_DATE().
--
-- 🔸 SYNTAX:
-- DATE_FORMAT(date, format)
--
-- 🔸 COMMON FORMAT SYMBOLS:
-- %d → Day (01-31)
-- %m → Month number (01-12)
-- %b → Short month name (Jan, Feb)
-- %M → Full month name (January, February)
-- %Y → 4-digit year
-- %W → Weekday name (Monday, Tuesday)
-- %H → Hour (00-23)
-- %i → Minute
--
-- 🔸 EXPLANATION:
-- DATE_FORMAT('2025-10-28', '%W, %M %e %Y') → 'Tuesday, October 28 2025'
--
-- 🔸 ANALOGY:
-- Think of it as dressing up a date for presentation — same person, new outfit.

-- Example 1: Simple format (DD/MM/YYYY)
SELECT DATE_FORMAT('2025-10-28', '%d/%m/%Y') AS FormattedDate;

-- Example 2: Full weekday + month name
SELECT DATE_FORMAT('2025-10-28', '%W, %M %Y') AS FullStyle;

-- Example 3: Custom text in format
SELECT DATE_FORMAT('2025-10-28', 'Date: %d-%m-%Y') AS CustomLabel;

-- =========================================================
-- 🎯 INTERVIEW QUESTIONS (DATE_FORMAT)
-- =========================================================
-- Q43: Format '2023-02-15' as "15th February 2023".
SELECT DATE_FORMAT('2023-02-15', '%D %M %Y') AS Formatted;

-- Q44: Show date as "Wednesday, 15-Feb-2023".
SELECT DATE_FORMAT('2023-02-15', '%W, %d-%b-%Y') AS FancyDate;

-- Q45: Combine DATE_FORMAT with CURDATE().
SELECT DATE_FORMAT(CURDATE(), '%M %d, %Y') AS TodayFormatted;


-- =========================================================
-- 🔹 5️ COMBINED FUNCTION EXAMPLES
-- =========================================================
-- Example 1: Convert string to date, then format it.
SELECT DATE_FORMAT(STR_TO_DATE('15/05/2024', '%d/%m/%Y'), '%M %Y') AS MonthYear;

-- Example 2: Convert number to CHAR and concatenate with text.
SELECT CONCAT('Employee salary is ₹', CAST(68000.75 AS CHAR)) AS Sentence;

-- Example 3: Format current timestamp.
SELECT DATE_FORMAT(NOW(), 'Today is %W, %M %d, %Y - Time: %H:%i:%s') AS FullTimestamp;

-- END OF SCRIPT
-- This script explains and demonstrates CAST(), CONVERT(), STR_TO_DATE(), DATE_FORMAT()
-- Run each block individually in MySQL Workbench to observe output clearly.

SELECT DATE_FORMAT(HireDate, '%D %M %Y') AS Formatted FROM Employees11;
