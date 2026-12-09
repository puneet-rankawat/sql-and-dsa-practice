-- MySQL basics: practice schema and queries (learning material, sample data only)

CREATE DATABASE IF NOT EXISTS practice_db;
USE practice_db;

CREATE TABLE departments (
    dept_id   INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    emp_id    INT PRIMARY KEY AUTO_INCREMENT,
    emp_name  VARCHAR(100) NOT NULL,
    dept_id   INT,
    salary    DECIMAL(10,2),
    join_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_name) VALUES ('IT'), ('Finance'), ('Operations');
INSERT INTO employees (emp_name, dept_id, salary, join_date) VALUES
    ('Asha', 1, 52000, '2022-04-01'),
    ('Rohit', 1, 61000, '2021-08-15'),
    ('Meera', 2, 48000, '2023-01-10'),
    ('Karan', 3, 39000, '2023-06-20');

-- 1. Filtering and sorting
SELECT emp_name, salary FROM employees WHERE salary > 45000 ORDER BY salary DESC;

-- 2. JOIN: employee with department name
SELECT e.emp_name, d.dept_name
FROM employees e
JOIN departments d ON d.dept_id = e.dept_id;

-- 3. GROUP BY with aggregate and HAVING
SELECT d.dept_name, COUNT(*) AS headcount, AVG(e.salary) AS avg_salary
FROM employees e
JOIN departments d ON d.dept_id = e.dept_id
GROUP BY d.dept_name
HAVING COUNT(*) >= 1;

-- 4. Second highest salary (subquery)
SELECT MAX(salary) AS second_highest
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- 5. Find duplicate names
SELECT emp_name, COUNT(*) AS cnt FROM employees GROUP BY emp_name HAVING cnt > 1;

-- 6. Index to speed up lookups by department, then check the plan
CREATE INDEX idx_emp_dept ON employees(dept_id);
EXPLAIN SELECT * FROM employees WHERE dept_id = 1;
