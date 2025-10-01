use model
-- Create tables for subquery examples
CREATE TABLE Employees_table (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    hire_date DATE,
    manager_id INT
);
go
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    budget DECIMAL(12, 2)
);
go
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    employee_id INT,
    sale_date DATE,
    amount DECIMAL(10, 2)
);
go
-- Insert sample data
INSERT INTO Employees_table (employee_id, employee_name, department, salary, hire_date, manager_id) VALUES
(1, 'John Doe', 'Sales', 60000, '2020-01-15', NULL),
(2, 'Jane Smith', 'Sales', 55000, '2021-03-20', 1),
(3, 'Mike Johnson', 'IT', 75000, '2019-06-10', NULL),
(4, 'Sarah Williams', 'IT', 70000, '2020-09-05', 3),
(5, 'Tom Brown', 'HR', 50000, '2021-11-12', NULL),
(6, 'Emily Davis', 'Sales', 58000, '2022-02-28', 1),
(7, 'David Wilson', 'IT', 72000, '2021-07-15', 3);
go
INSERT INTO Departments (department_id, department_name, budget) VALUES
(1, 'Sales', 500000),
(2, 'IT', 750000),
(3, 'HR', 300000);
go
INSERT INTO Sales (sale_id, employee_id, sale_date, amount) VALUES
(101, 2, '2024-01-10', 5000),
(102, 2, '2024-01-15', 7500),
(103, 6, '2024-01-20', 3000),
(104, 2, '2024-02-05', 6000),
(105, 6, '2024-02-10', 8000),
(106, 1, '2024-02-15', 4500);
go
-- SCALAR SUBQUERIES
SELECT 
    employee_name,
    salary,
    (SELECT AVG(salary) FROM Employees_table) AS avg_salary,
    salary - (SELECT AVG(salary) FROM Employees_table) AS difference
FROM Employees_table;

-- CORRELATED SUBQUERIES
SELECT 
    e1.employee_name,
    e1.department_id,
    e1.salary,
    (SELECT AVG(e2.salary) 
     FROM Employees_table e2 
     WHERE e2.department_id = e1.department_id) AS dept_avg_salary
FROM Employees_table e1
WHERE e1.salary > (
    SELECT AVG(e2.salary)
    FROM Employees_table e2
    WHERE e2.department_id = e1.department_id
);
-- SUBQUERIES WITH IN
SELECT 
    employee_name,
    department_id
FROM Employees_table
WHERE employee_id IN (
    SELECT DISTINCT employee_id
    FROM Sales
);

-- SUBQUERIES WITH EXISTS
SELECT 
    e.employee_name,
    e.department_id
FROM Employees_table e
WHERE EXISTS (
    SELECT 1
    FROM Sales s
    WHERE s.employee_id = e.employee_id
);

-- SUBQUERIES WITH =
SELECT 
    employee_name,
    salary
FROM Employees_table
WHERE salary = (SELECT MAX(salary) FROM Employees_table);

