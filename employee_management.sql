CREATE DATABASE EmployeeManagement;
USE EmployeeManagement;

-- CREATING DEPARTMENT TABLE 

CREATE TABLE Department (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

-- CREATING EMPLOYEE TABLE 

CREATE TABLE Employee (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    age INT,
    gender VARCHAR(10),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    salary DECIMAL(10,2),
    hire_date DATE,
    department_id INT,
    FOREIGN KEY (department_id)
    REFERENCES Department(department_id)
);

-- INSERTING VALUES IN DEPARTMENT TABLE 

INSERT INTO Department (department_name)
VALUES
('HR'),
('IT'),
('Finance'),
('Marketing');

-- INSERTING VALES IN EMPLOYEE TABLE

INSERT INTO Employee
(employee_name, age, gender, email, phone, salary, hire_date, department_id)
VALUES
('Rahul Sharma',24,'Male','rahul@gmail.com','9876543210',50000,'2024-01-10',2),

('Priya Singh',23,'Female','priya@gmail.com','9876543211',45000,'2024-02-15',1),

('Aman Verma',26,'Male','aman@gmail.com','9876543212',62000,'2023-12-05',3),

('Neha Gupta',25,'Female','neha@gmail.com','9876543213',55000,'2024-03-01',2),

('Rohit Kumar',27,'Male','rohit@gmail.com','9876543214',48000,'2024-04-12',4);

-- 1. INSERT OPERATION
INSERT INTO Employee
(employee_name, age, gender, email, phone, salary, hire_date, department_id)
VALUES
('Anil Singh',21,'Male','anil@gmail.com','9876500000',70000,'2025-06-01',2);

-- 2.READ 
SELECT * FROM Employee;

-- 3.UPDATE
UPDATE Employee
SET salary = 75000
WHERE employee_id = 6;

-- 4.DELETE
DELETE FROM Employee
WHERE employee_id = 6;

-- 5.SHOWING EMPLOYEE WITH DEPARTMENT 
SELECT
e.employee_id,
e.employee_name,
d.department_name,
e.salary
FROM Employee e
JOIN Department d
ON e.department_id = d.department_id;

-- 6.EMPLOYEES WHOSE SALARY GREATER THAN 50K
SELECT *
FROM Employee
WHERE salary > 50000;

-- 7.SORT EMPLOYEE ACC TO SALARY 
SELECT *
FROM Employee
ORDER BY salary DESC;

-- 8.DEPARTMENT WISE EMPLOYEE COUNT
SELECT
d.department_name,
COUNT(e.employee_id) AS TotalEmployees
FROM Department d
JOIN Employee e
ON d.department_id = e.department_id
GROUP BY d.department_name;

-- 9.AVERAGE SALARY
SELECT
AVG(salary) AS AverageSalary
FROM Employee;

-- 10.HIGHEST SALARY
SELECT
MAX(salary) AS HighestSalary
FROM Employee;

-- 11.SEARCH EMPLOYEE
SELECT *
FROM Employee
WHERE employee_name LIKE '%Rahul%';

-- 12. EMPLOYEES IN IT DEPARTMENT
SELECT
e.employee_name,
d.department_name
FROM Employee e
JOIN Department d
ON e.department_id = d.department_id
WHERE d.department_name = 'IT';
