-- =====================================================
-- CTE (COMMON TABLE EXPRESSION)
-- =====================================================

-- DEFINITION:
-- CTE stands for Common Table Expression.
-- It is a temporary named result set that exists
-- only during the execution of a single SQL statement.

-- It is defined using the WITH keyword.
-- It helps break complex queries into smaller,
-- readable and reusable parts.

-- SYNTAX:
-- WITH cte_name AS (
--     SELECT ...
-- )
-- SELECT ...
-- FROM cte_name;


-- =====================================================
-- EMPLOYEE TABLE
-- =====================================================

-- | emp_id | fname | dept | salary |
-- |--------|-------|------|--------|
-- | 1      | Rahul | IT   | 50000  |
-- | 2      | Amit  | IT   | 60000  |
-- | 3      | Priya | IT   | 40000  |
-- | 4      | Sneha | HR   | 45000  |
-- | 5      | Raj   | HR   | 55000  |
-- | 6      | Neha  | HR   | 35000  |


-- =====================================================
-- USE CASE 1:
-- FIND EMPLOYEES WHOSE SALARY IS ABOVE THEIR
-- DEPARTMENT'S AVERAGE SALARY.
-- =====================================================

-- STEP 1: NORMAL APPROACH USING SUBQUERY

-- A subquery calculates the average salary of the
-- current employee's department.
-- The outer query selects employees earning above
-- that department's average salary.

SELECT fname, dept, salary
FROM Employee e
WHERE salary > (
    SELECT AVG(salary)
    FROM Employee
    WHERE dept = e.dept
);

-- EXPECTED OUTPUT:
-- IT average = (50000 + 60000 + 40000) / 3
--            = 50000
--
-- HR average = (45000 + 55000 + 35000) / 3
--            = 45000
--
-- | fname | dept | salary |
-- |-------|------|--------|
-- | Amit  | IT   | 60000  |
-- | Raj   | HR   | 55000  |


-- =====================================================
-- STEP 2: USING CTE
-- =====================================================

-- WITH: Used to define a CTE.
-- avg_sal: Name of the CTE.
-- AS: Defines the query that generates the CTE result.
-- GROUP BY dept: Calculates the average separately
-- for each department.

WITH avg_sal AS (

    SELECT
        dept,
        AVG(salary) AS avg_salary
    FROM Employee
    GROUP BY dept

)

-- The CTE result is now available to the main query.
-- JOIN connects employees with their department's average.
-- WHERE selects employees earning above that average.

SELECT
    e.emp_id,
    e.fname,
    e.dept,
    e.salary,
    a.avg_salary
FROM Employee e

JOIN avg_sal a
ON e.dept = a.dept

WHERE e.salary > a.avg_salary;


-- EXPECTED OUTPUT:
-- | emp_id | fname | dept | salary | avg_salary |
-- |--------|-------|------|--------|------------|
-- | 2      | Amit  | IT   | 60000  | 50000      |
-- | 5      | Raj   | HR   | 55000  | 45000      |


-- =====================================================
-- UNDERSTANDING HOW THE CTE WORKS
-- =====================================================

-- First, the CTE calculates department-wise averages.

-- CTE RESULT: avg_sal
-- | dept | avg_salary |
-- |------|------------|
-- | IT   | 50000      |
-- | HR   | 45000      |

-- Next, JOIN matches each employee with their
-- department's average salary.

-- Finally, WHERE filters employees whose salary
-- is greater than their department's average.


-- =====================================================
-- USE CASE 2:
-- FIND THE HIGHEST-PAID EMPLOYEE IN EACH DEPARTMENT.
-- =====================================================

-- STEP 1: CREATE A CTE TO FIND MAXIMUM SALARY
-- FOR EACH DEPARTMENT.

-- MAX(salary): Finds the highest salary.
-- GROUP BY dept: Calculates the maximum separately
-- for each department.

WITH max_sal_per_dept AS (

    SELECT
        dept,
        MAX(salary) AS max_salary
    FROM Employee
    GROUP BY dept

)

-- STEP 2: JOIN THE CTE WITH THE EMPLOYEE TABLE.
-- ON: Matches employees with their department.
-- WHERE: Selects employees whose salary equals
-- the maximum salary of their department.

SELECT
    e.fname,
    e.dept,
    e.salary,
    m.max_salary

FROM Employee e

JOIN max_sal_per_dept m
ON e.dept = m.dept

WHERE e.salary = m.max_salary;


-- EXPECTED OUTPUT:
-- | fname | dept | salary | max_salary |
-- |-------|------|--------|------------|
-- | Amit  | IT   | 60000  | 60000      |
-- | Raj   | HR   | 55000  | 55000      |


-- =====================================================
-- UNDERSTANDING THE SECOND CTE
-- =====================================================

-- FIRST: CTE calculates maximum salary per department.

-- CTE RESULT: max_sal_per_dept
-- | dept | max_salary |
-- |------|------------|
-- | IT   | 60000      |
-- | HR   | 55000      |

-- SECOND: JOIN connects the CTE with Employee table.

-- THIRD: WHERE filters employees whose salary
-- matches the department's maximum salary.

-- NOTE:
-- If multiple employees share the highest salary
-- in a department, all of them will be returned.


-- =====================================================
-- IMPORTANT CTE DEFINITIONS
-- =====================================================

-- 1. CTE:
-- A temporary named result set used within a
-- single SQL statement.

-- 2. WITH:
-- Keyword used to define a CTE.

-- 3. AS:
-- Introduces the query that generates the CTE result.

-- 4. CTE NAME:
-- The temporary name assigned to the result set.

-- 5. SUBQUERY:
-- A query written inside another SQL query.

-- 6. JOIN:
-- Combines related records from multiple tables
-- or a table and a CTE.

-- 7. GROUP BY:
-- Groups rows based on one or more columns.

-- 8. AVG():
-- Calculates the average value.

-- 9. MAX():
-- Returns the maximum value.

-- 10. WHERE:
-- Filters records based on a condition.


-- =====================================================
-- CTE VS SUBQUERY
-- =====================================================

-- SUBQUERY:
-- A query nested inside another query.
-- Useful for performing calculations or filtering.

-- CTE:
-- A named temporary result set defined using WITH.
-- Makes complex queries easier to read and organize.

-- CTE can be referenced multiple times in the same
-- SQL statement.

-- A normal CTE does not create a permanent table.
-- It exists only for the duration of that statement.


-- =====================================================
-- IMPORTANT INTERVIEW POINTS
-- =====================================================

-- 1. CTE stands for Common Table Expression.
-- 2. CTE is created using the WITH keyword.
-- 3. CTE exists only during one SQL statement.
-- 4. CTE improves query readability and organization.
-- 5. CTE can be used with SELECT, INSERT, UPDATE and DELETE.
-- 6. Multiple CTEs can be defined in one WITH clause.
-- 7. CTE can be joined with regular tables.
-- 8. CTE can be used instead of nested subqueries.
-- 9. Recursive CTEs can handle hierarchical data.
-- 10. CTE is not automatically faster than a subquery.

-- =====================================================
-- END OF CTE
-- =====================================================