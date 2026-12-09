-- =====================================================
-- TRIGGER IN SQL (POSTGRESQL)
-- =====================================================

-- DEFINITION:
-- A Trigger is a special database mechanism that automatically
-- executes a predefined function when a specified event occurs
-- on a table or view.

-- USE CASE:
-- Prevent employees from having negative salaries.
-- If salary < 0, automatically set salary = 0.


-- EMPLOYEE TABLE:
-- | emp_id | fname | salary |
-- |--------|-------|--------|
-- | 1      | Rahul | 50000  |
-- | 2      | Amit  | 60000  |
-- | 3      | Priya | 70000  |


-- =====================================================
-- STEP 1: CREATE TRIGGER FUNCTION
-- =====================================================

-- A Trigger Function contains the logic executed by a trigger.
-- RETURNS TRIGGER specifies that this function is a trigger function.
-- NEW represents the new row being inserted or updated.
-- OLD represents the existing row before UPDATE or DELETE.
-- := is the assignment operator in PL/pgSQL.
-- RETURN NEW sends the modified row back to the database.


-- =====================================================
-- CREATE STORED PROCEDURE
-- =====================================================

-- This procedure updates an employee's salary
-- using employee ID and new salary.

CREATE OR REPLACE PROCEDURE update_emp_salary(
    p_emp_id INT,
    p_salary NUMERIC
)
LANGUAGE plpgsql
AS $$
BEGIN

    UPDATE Employee
    SET salary = p_salary
    WHERE emp_id = p_emp_id;

END;
$$;






CREATE OR REPLACE FUNCTION check_salary()
RETURNS TRIGGER AS $$
BEGIN

    -- Check whether the new salary is negative.
    IF NEW.salary < 0 THEN

        -- If negative, change the salary to 0.
        NEW.salary := 0;

    END IF;

    -- Return the modified row.
    RETURN NEW;

END;
$$ LANGUAGE plpgsql;


-- =====================================================
-- STEP 2: CREATE TRIGGER
-- =====================================================

-- CREATE TRIGGER: Creates a trigger.
-- BEFORE: Executes before the database operation.
-- INSERT OR UPDATE: Specifies the events that activate it.
-- ON Employee: Attaches the trigger to the Employee table.
-- FOR EACH ROW: Executes separately for every affected row.
-- EXECUTE FUNCTION: Calls the trigger function.

CREATE TRIGGER check_employee_salary
BEFORE INSERT OR UPDATE ON Employee
FOR EACH ROW
EXECUTE FUNCTION check_salary();


-- =====================================================
-- STEP 3: TEST WITH NEGATIVE SALARY
-- =====================================================

-- Try to update employee 3's salary to -1000.
-- The trigger automatically changes -1000 to 0.

CALL update_emp_salary(3, -1000);

-- Display the Employee table.
SELECT * FROM Employee ORDER BY emp_id;

-- EXPECTED OUTPUT:
-- | emp_id | fname | salary |
-- |--------|-------|--------|
-- | 1      | Rahul | 50000  |
-- | 2      | Amit  | 60000  |
-- | 3      | Priya | 0      |


-- =====================================================
-- STEP 4: TEST WITH POSITIVE SALARY
-- =====================================================

-- Update employee 3's salary to 91000.
-- Since the salary is positive, no modification is required.

CALL update_emp_salary(3, 91000);

-- Display the updated Employee table.
SELECT * FROM Employee ORDER BY emp_id;

-- EXPECTED OUTPUT:
-- | emp_id | fname | salary |
-- |--------|-------|--------|
-- | 1      | Rahul | 50000  |
-- | 2      | Amit  | 60000  |
-- | 3      | Priya | 91000  |


-- =====================================================
-- IMPORTANT TRIGGER DEFINITIONS
-- =====================================================

-- BEFORE TRIGGER:
-- Executes before INSERT, UPDATE or DELETE.

-- AFTER TRIGGER:
-- Executes after INSERT, UPDATE or DELETE.

-- INSERT:
-- Activates the trigger when a new row is inserted.

-- UPDATE:
-- Activates the trigger when an existing row is updated.

-- DELETE:
-- Activates the trigger when a row is deleted.

-- NEW:
-- Contains the new row values during INSERT or UPDATE.

-- OLD:
-- Contains the previous row values during UPDATE or DELETE.

-- FOR EACH ROW:
-- Executes the trigger separately for every affected row.

-- FOR EACH STATEMENT:
-- Executes the trigger once for the entire SQL statement.


-- =====================================================
-- IMPORTANT TYPES OF TRIGGER EVENTS
-- =====================================================

-- BEFORE INSERT  : Executes before inserting a row.
-- AFTER INSERT   : Executes after inserting a row.
-- BEFORE UPDATE  : Executes before updating a row.
-- AFTER UPDATE   : Executes after updating a row.
-- BEFORE DELETE  : Executes before deleting a row.
-- AFTER DELETE   : Executes after deleting a row.
-- TRUNCATE       : Executes when TRUNCATE is performed.
--                  TRUNCATE triggers are statement-level.


-- =====================================================
-- INTERVIEW NOTES
-- =====================================================

-- 1. A trigger executes automatically when its event occurs.
-- 2. A trigger is associated with a table or view.
-- 3. PostgreSQL trigger functions return TRIGGER.
-- 4. NEW and OLD are special records.
-- 5. BEFORE triggers can modify NEW row values.
-- 6. AFTER triggers are useful for auditing and logging.
-- 7. Triggers can help maintain data consistency.
-- 8. CHECK constraints are simpler for basic rules like salary >= 0.

-- =====================================================
-- END OF TRIGGER
-- =====================================================