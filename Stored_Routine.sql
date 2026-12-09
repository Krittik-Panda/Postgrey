-- =====================================================
-- STORED PROCEDURE IN POSTGRESQL
-- =====================================================

-- DEFINITION:
-- A Stored Procedure is a named block of SQL statements
-- stored in the database and executed when explicitly called.
--
-- USE CASE:
-- Update an employee's salary using employee ID.
--
-- IMPORTANT:
-- PROCEDURES are called using CALL.
-- They do not need to return a value.
-- They can perform INSERT, UPDATE and DELETE operations.


-- =====================================================
-- EMPLOYEE TABLE
-- =====================================================

-- | emp_id | fname | dept | salary |
-- |--------|-------|------|--------|
-- | 1      | Rahul | IT   | 50000  |
-- | 2      | Amit  | IT   | 60000  |
-- | 3      | Priya | HR   | 70000  |
-- | 4      | Sneha | HR   | 45000  |
-- | 5      | Raj   | IT   | 55000  |


-- =====================================================
-- STEP 1: CREATE STORED PROCEDURE
-- =====================================================

-- CREATE OR REPLACE PROCEDURE:
-- Creates a new procedure or replaces an existing one.
--
-- p_employee_id: Input parameter containing employee ID.
-- p_new_salary: Input parameter containing new salary.
--
-- LANGUAGE plpgsql:
-- Specifies PostgreSQL's procedural language.
--
-- BEGIN and END:
-- Define the procedure's execution block.
--
-- UPDATE:
-- Changes the employee's salary.
--
-- WHERE:
-- Identifies the employee using emp_id.

CREATE OR REPLACE PROCEDURE update_emp_salary(
    p_employee_id INT,
    p_new_salary NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN

    UPDATE Employee
    SET salary = p_new_salary
    WHERE emp_id = p_employee_id;

END;
$$;


-- =====================================================
-- STEP 2: CALL STORED PROCEDURE
-- =====================================================

-- CALL is used to execute a stored procedure.
--
-- Here:
-- Employee ID = 4
-- New salary = 80000

CALL update_emp_salary(4, 80000);


-- =====================================================
-- STEP 3: CHECK UPDATED TABLE
-- =====================================================

SELECT * FROM Employee ORDER BY emp_id;

-- EXPECTED OUTPUT:
-- | emp_id | fname | dept | salary |
-- |--------|-------|------|--------|
-- | 1      | Rahul | IT   | 50000  |
-- | 2      | Amit  | IT   | 60000  |
-- | 3      | Priya | HR   | 70000  |
-- | 4      | Sneha | HR   | 80000  |
-- | 5      | Raj   | IT   | 55000  |


-- =====================================================
-- USER-DEFINED FUNCTION (UDF)
-- =====================================================

-- DEFINITION:
-- A User-Defined Function is a custom function created
-- by the user to perform a particular task and return
-- a value or a set of values.
--
-- USE CASE:
-- Find the highest-paid employee in a given department.
--
-- IMPORTANT:
-- FUNCTIONS are called using SELECT.
-- Functions must have a RETURN type.
-- They can return a single value, multiple values,
-- a table or a set of records.


-- =====================================================
-- STEP 1: CREATE USER-DEFINED FUNCTION
-- =====================================================

-- CREATE OR REPLACE FUNCTION:
-- Creates a new function or replaces an existing one.
--
-- dept_name VARCHAR:
-- Input parameter containing department name.
--
-- RETURNS TABLE:
-- Specifies that the function returns a table.
--
-- emp_id INT:
-- First output column.
--
-- fname VARCHAR:
-- Second output column.
--
-- salary NUMERIC:
-- Third output column.
--
-- RETURN QUERY:
-- Executes a query and returns its result as output.
--
-- MAX():
-- Finds the maximum salary in the given department.
--
-- The outer query returns employee details whose
-- salary matches the department's maximum salary.

CREATE OR REPLACE FUNCTION dept_max_sal_emp1(
    dept_name VARCHAR
)
RETURNS TABLE(
    emp_id INT,
    fname VARCHAR,
    salary NUMERIC
)
AS $$
BEGIN

    RETURN QUERY

    SELECT
        e.emp_id,
        e.fname,
        e.salary

    FROM Employee e

    WHERE e.dept = dept_name

    AND e.salary = (

        SELECT MAX(emp.salary)
        FROM Employee emp
        WHERE emp.dept = dept_name

    );

END;
$$ LANGUAGE plpgsql;


-- =====================================================
-- STEP 2: CALL USER-DEFINED FUNCTION
-- =====================================================

-- SELECT is used to call a function.
--
-- Here:
-- Department name = IT
-- Find the employee with the highest salary in IT.

SELECT * FROM dept_max_sal_emp1('IT');


-- EXPECTED OUTPUT:
-- | emp_id | fname | salary |
-- |--------|-------|--------|
-- | 2      | Amit  | 60000  |


-- =====================================================
-- STEP 3: CALL FUNCTION FOR ANOTHER DEPARTMENT
-- =====================================================

SELECT * FROM dept_max_sal_emp1('HR');

-- EXPECTED OUTPUT:
-- | emp_id | fname | salary |
-- |--------|-------|--------|
-- | 3      | Priya | 70000  |


-- =====================================================
-- IMPORTANT DEFINITIONS
-- =====================================================

-- 1. STORED PROCEDURE:
-- A named SQL program stored in the database.
-- Executed explicitly using CALL.

-- 2. USER-DEFINED FUNCTION:
-- A custom database function created by the user.
-- Returns a value or a set of values.

-- 3. INPUT PARAMETER:
-- A value passed to a procedure or function.

-- 4. RETURNS:
-- Specifies the return type of a function.

-- 5. RETURNS TABLE:
-- Specifies that a function returns multiple rows
-- with defined column names and data types.

-- 6. RETURN QUERY:
-- Executes a query and returns its result from
-- a PL/pgSQL set-returning function.

-- 7. CALL:
-- Executes a stored procedure.

-- 8. SELECT:
-- Commonly used to execute a function and retrieve
-- its returned result.

-- 9. LANGUAGE plpgsql:
-- Specifies PostgreSQL's procedural SQL language.


-- =====================================================
-- STORED PROCEDURE VS USER-DEFINED FUNCTION
-- =====================================================

-- | Feature          | Procedure       | Function       |
-- |------------------|-----------------|----------------|
-- | Creation         | PROCEDURE       | FUNCTION       |
-- | Execution        | CALL            | SELECT         |
-- | Return value     | Not required    | Required       |
-- | RETURNS keyword  | Not required    | Required       |
-- | Main purpose     | Perform actions | Return results |
-- | UPDATE/INSERT    | Yes             | Yes, with SQL  |
-- | Can return table | Via output       | RETURNS TABLE  |

-- NOTE:
-- PostgreSQL functions can also perform database
-- modifications, but procedures are often preferred
-- for standalone operations and transaction control.
--
-- Functions cannot perform transaction control using
-- COMMIT or ROLLBACK in the same way procedures can.
--
-- A procedure can use transaction control in supported
-- CALL contexts, subject to PostgreSQL restrictions.


-- =====================================================
-- INTERVIEW REVISION
-- =====================================================

-- Q1. How do you execute a stored procedure?
-- ANSWER: Using CALL procedure_name();

-- Q2. How do you execute a user-defined function?
-- ANSWER: Using SELECT function_name();

-- Q3. Can a function return multiple rows?
-- ANSWER: Yes, using RETURNS TABLE or SETOF.

-- Q4. Can a procedure return a value?
-- ANSWER: It can use OUT/INOUT parameters,
-- but it does not return a function-style value.

-- Q5. What is PL/pgSQL?
-- ANSWER: PostgreSQL's procedural language that supports
-- variables, conditions, loops and exception handling.

-- Q6. What is the difference between RETURN and RETURN QUERY?
-- ANSWER:
-- RETURN: Returns a value or ends function execution.
-- RETURN QUERY: Appends rows from a query to the
-- result of a set-returning function.

-- =====================================================
--No. A stored procedure and a user-defined function (UDF) are both user-created database routines, but they are different types of routines in PostgreSQL.

--Think of it this way:
-- User-defined function: A routine that returns a value or table.
-- Stored procedure: A routine designed to execute a sequence of operations, such as INSERT, UPDATE, or DELETE.
-- =====================================================