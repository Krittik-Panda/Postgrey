-- =====================================================
-- LAG() AND LEAD() WINDOW FUNCTIONS
-- =====================================================

-- LAG()
-- Gets the value from the previous row.
-- Syntax: LAG(column_name, offset, default_value) OVER(ORDER BY column_name)

-- Employee Table
-- | fname | dept | salary |
-- |-------|------|--------|
-- | Rahul | IT   | 50000  |
-- | Amit  | IT   | 60000  |
-- | Priya | IT   | 40000  |
-- | Sneha | HR   | 45000  |
-- | Raj   | HR   | 55000  |

-- Example:
SELECT
    fname,
    salary,
    LAG(salary) OVER(ORDER BY salary) AS prev_salary
FROM Employee;

-- Output (assuming salaries are sorted ascending):
-- | fname | salary | prev_salary |
-- |-------|--------|-------------|
-- | Priya | 40000  | NULL        |
-- | Sneha | 45000  | 40000       |
-- | Rahul | 50000  | 45000       |
-- | Raj   | 55000  | 50000       |
-- | Amit  | 60000  | 55000       |


-- =====================================================
-- LEAD()
-- =====================================================

-- Gets the value from the next row.
-- Syntax: LEAD(column_name, offset, default_value) OVER(ORDER BY column_name)

-- Example:
SELECT
    fname,
    salary,
    LEAD(salary) OVER(ORDER BY salary) AS next_salary
FROM Employee;

-- Output:
-- | fname | salary | next_salary |
-- |-------|--------|-------------|
-- | Priya | 40000  | 45000       |
-- | Sneha | 45000  | 50000       |
-- | Rahul | 50000  | 55000       |
-- | Raj   | 55000  | 60000       |
-- | Amit  | 60000  | NULL        |


-- =====================================================
-- LAG() WITHOUT ORDER BY
-- =====================================================

-- Gets the previous row's salary based on the window order.
-- Without ORDER BY, the row sequence is not guaranteed.

SELECT
    fname,
    salary,
    LAG(salary) OVER() AS prev_salary
FROM Employee;


-- =====================================================
-- LEAD() WITHOUT ORDER BY
-- =====================================================

-- Gets the next row's salary based on the window order.
-- Without ORDER BY, the row sequence is not guaranteed.

SELECT
    fname,
    salary,
    LEAD(salary) OVER() AS next_salary
FROM Employee;


-- =====================================================
-- CALCULATE SALARY DIFFERENCE USING LEAD()
-- =====================================================

-- salary - next employee's salary

SELECT
    fname,
    salary,
    LEAD(salary) OVER(ORDER BY salary) AS next_salary,
    salary - LEAD(salary) OVER(ORDER BY salary) AS salary_diff
FROM Employee;

-- Output:
-- | fname | salary | next_salary | salary_diff |
-- |-------|--------|-------------|-------------|
-- | Priya | 40000  | 45000       | -5000       |
-- | Sneha | 45000  | 50000       | -5000       |
-- | Rahul | 50000  | 55000       | -5000       |
-- | Raj   | 55000  | 60000       | -5000       |
-- | Amit  | 60000  | NULL        | NULL        |


-- =====================================================
-- CALCULATE SALARY DIFFERENCE USING LAG()
-- =====================================================

-- salary - previous employee's salary

SELECT
    fname,
    salary,
    LAG(salary) OVER(ORDER BY salary) AS prev_salary,
    salary - LAG(salary) OVER(ORDER BY salary) AS salary_diff
FROM Employee;

-- Output:
-- | fname | salary | prev_salary | salary_diff |
-- |-------|--------|-------------|-------------|
-- | Priya | 40000  | NULL        | NULL        |
-- | Sneha | 45000  | 40000       | 5000        |
-- | Rahul | 50000  | 45000       | 5000        |
-- | Raj   | 55000  | 50000       | 5000        |
-- | Amit  | 60000  | 55000       | 5000        |


-- =====================================================
-- LAG() AND LEAD() WITH OFFSET
-- =====================================================

-- LAG(salary, 2) means get salary from 2 rows before.

SELECT
    fname,
    salary,
    LAG(salary, 2) OVER(ORDER BY salary) AS salary_2_rows_before
FROM Employee;


-- LEAD(salary, 2) means get salary from 2 rows after.

SELECT
    fname,
    salary,
    LEAD(salary, 2) OVER(ORDER BY salary) AS salary_2_rows_after
FROM Employee;


-- =====================================================
-- LAG() AND LEAD() WITH DEFAULT VALUE
-- =====================================================

-- LAG(salary, 1, 0)
-- 1 = Previous row
-- 0 = Default value if previous row does not exist.

SELECT
    fname,
    salary,
    LAG(salary, 1, 0) OVER(ORDER BY salary) AS prev_salary
FROM Employee;


-- LEAD(salary, 1, 0)
-- 1 = Next row
-- 0 = Default value if next row does not exist.

SELECT
    fname,
    salary,
    LEAD(salary, 1, 0) OVER(ORDER BY salary) AS next_salary
FROM Employee;


-- =====================================================
-- LAG() VS LEAD()
-- =====================================================

-- LAG()  : Accesses the previous row.
-- LEAD() : Accesses the next row.
-- LAG(salary, 2)  : Accesses 2 rows before.
-- LEAD(salary, 2) : Accesses 2 rows after.
-- ORDER BY          : Defines the logical row sequence.
-- OVER()            : Makes LAG() and LEAD() window functions.
-- NULL              : Returned when the requested row does not exist.