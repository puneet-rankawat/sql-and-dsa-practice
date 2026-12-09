-- MySQL stored procedure examples (practice, uses the tables from mysql_basics.sql)

DELIMITER //

-- Return employees of one department
CREATE PROCEDURE get_employees_by_dept(IN p_dept_id INT)
BEGIN
    SELECT emp_id, emp_name, salary
    FROM employees
    WHERE dept_id = p_dept_id;
END //

-- Give a percentage raise to one department inside a transaction
CREATE PROCEDURE give_raise(IN p_dept_id INT, IN p_percent DECIMAL(5,2))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;
    UPDATE employees
    SET salary = salary + (salary * p_percent / 100)
    WHERE dept_id = p_dept_id;
    COMMIT;
END //

DELIMITER ;

CALL get_employees_by_dept(1);
CALL give_raise(1, 5.00);
