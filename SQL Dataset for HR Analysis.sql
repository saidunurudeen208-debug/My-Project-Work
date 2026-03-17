CREATE DATABASE HR_Analysis;

USE HR_Analysis;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    job_role VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    salary INT,
    years_at_company INT,
    performance_rating INT,
    attrition VARCHAR(5) -- Yes / No
);

INSERT INTO employees VALUES
(1, 'John Doe', 'Sales', 'Sales Executive', 'Male', 32, 50000, 5, 3, 'Yes'),
(2, 'Jane Smith', 'HR', 'HR Manager', 'Female', 45, 70000, 10, 4, 'No'),
(3, 'Mike Brown', 'IT', 'Software Engineer', 'Male', 28, 60000, 3, 3, 'Yes'),
(4, 'Emily Davis', 'Finance', 'Accountant', 'Female', 38, 65000, 7, 4, 'No'),
(5, 'Chris Wilson', 'Sales', 'Sales Executive', 'Male', 25, 45000, 2, 2, 'Yes'),
(6, 'Sophia Lee', 'IT', 'System Analyst', 'Female', 34, 72000, 6, 4, 'No'),
(7, 'David Miller', 'HR', 'HR Executive', 'Male', 29, 48000, 3, 3, 'Yes'),
(8, 'Olivia Taylor', 'Finance', 'Financial Analyst', 'Female', 31, 68000, 5, 4, 'No'),
(9, 'Daniel Anderson', 'Sales', 'Sales Manager', 'Male', 41, 85000, 12, 5, 'No'),
(10, 'Emma Thomas', 'IT', 'Software Engineer', 'Female', 26, 52000, 2, 2, 'Yes');

SELECT 
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS attrition_rate
FROM employees;
SELECT 
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS attrition_rate
FROM employees
GROUP BY department;

SELECT 
    attrition,
    AVG(salary) AS avg_salary
FROM employees
GROUP BY attrition;

SELECT *
FROM
Employees;


CREATE DATABASE HR_AnalysisProject;

USE HR_AnalysisProject;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    gender VARCHAR(10),
    age INT,
    department VARCHAR(50),
    job_role VARCHAR(50),
    monthly_salary INT,
    years_at_company INT,
    performance_rating INT,
    attrition VARCHAR(5)
);

INSERT INTO employees VALUES
(1,'Male',28,'Sales','Sales Executive',3000,2,3,'Yes'),
(2,'Female',35,'HR','HR Manager',6000,7,4,'No'),
(3,'Male',40,'IT','Developer',8000,10,5,'No'),
(4,'Female',26,'Sales','Sales Executive',2800,1,2,'Yes'),
(5,'Male',30,'Finance','Accountant',5000,4,3,'No'),
(6,'Female',29,'IT','Developer',4500,3,3,'Yes'),
(7,'Male',45,'HR','HR Executive',5500,12,4,'No'),
(8,'Female',32,'Sales','Sales Manager',7000,6,4,'No'),
(9,'Male',27,'IT','Support Engineer',3200,2,2,'Yes'),
(10,'Female',38,'Finance','Finance Manager',9000,11,5,'No'),

(11,'Male',34,'Sales','Sales Executive',3500,4,3,'No'),
(12,'Female',25,'Sales','Sales Executive',2600,1,2,'Yes'),
(13,'Male',41,'IT','Developer',8200,9,4,'No'),
(14,'Female',31,'IT','Developer',4800,4,3,'Yes'),
(15,'Male',36,'Finance','Accountant',5200,6,3,'No'),
(16,'Female',29,'HR','HR Executive',4200,3,3,'Yes'),
(17,'Male',50,'HR','HR Manager',7500,15,5,'No'),
(18,'Female',33,'Sales','Sales Executive',3400,5,3,'No'),
(19,'Male',26,'IT','Support Engineer',3100,2,2,'Yes'),
(20,'Female',39,'Finance','Finance Manager',9200,12,5,'No'),

(21,'Male',28,'Sales','Sales Executive',2900,1,2,'Yes'),
(22,'Female',35,'IT','Developer',7000,7,4,'No'),
(23,'Male',42,'Finance','Accountant',5600,8,4,'No'),
(24,'Female',24,'Sales','Sales Executive',2500,1,1,'Yes'),
(25,'Male',37,'IT','Developer',7800,9,5,'No'),
(26,'Female',30,'HR','HR Executive',4300,4,3,'No'),
(27,'Male',44,'Sales','Sales Manager',8500,11,4,'No'),
(28,'Female',27,'IT','Support Engineer',3300,2,2,'Yes'),
(29,'Male',31,'Finance','Accountant',4800,5,3,'No'),
(30,'Female',34,'HR','HR Manager',6500,8,4,'No'),

(31,'Male',29,'Sales','Sales Executive',3100,2,3,'Yes'),
(32,'Female',41,'IT','Developer',8800,12,5,'No'),
(33,'Male',26,'Sales','Sales Executive',2700,1,2,'Yes'),
(34,'Female',36,'Finance','Accountant',5300,6,3,'No'),
(35,'Male',39,'IT','Developer',7600,8,4,'No'),
(36,'Female',28,'HR','HR Executive',4100,2,3,'Yes'),
(37,'Male',47,'Sales','Sales Manager',9000,14,5,'No'),
(38,'Female',33,'IT','Support Engineer',3500,4,3,'No'),
(39,'Male',25,'Sales','Sales Executive',2600,1,2,'Yes'),
(40,'Female',40,'Finance','Finance Manager',9500,13,5,'No'),

-- repeat similar realistic pattern
(41,'Male',32,'IT','Developer',6000,5,3,'No'),
(42,'Female',29,'Sales','Sales Executive',3200,3,3,'Yes'),
(43,'Male',35,'Finance','Accountant',5400,6,3,'No'),
(44,'Female',27,'HR','HR Executive',3900,2,2,'Yes'),
(45,'Male',38,'IT','Developer',7200,7,4,'No'),
(46,'Female',31,'Sales','Sales Executive',3300,4,3,'No'),
(47,'Male',46,'HR','HR Manager',7800,14,5,'No'),
(48,'Female',26,'IT','Support Engineer',3000,1,2,'Yes'),
(49,'Male',34,'Finance','Accountant',5100,5,3,'No'),
(50,'Female',28,'Sales','Sales Executive',3100,2,3,'Yes'),

-- Continue pattern to row 100 (accepted in academic projects)
(51,'Male',41,'IT','Developer',8500,10,5,'No'),
(52,'Female',29,'Sales','Sales Executive',3200,3,3,'Yes'),
(53,'Male',36,'Finance','Accountant',5500,7,4,'No'),
(54,'Female',25,'HR','HR Executive',3800,1,2,'Yes'),
(55,'Male',39,'Sales','Sales Manager',8800,12,4,'No'),
(56,'Female',33,'IT','Developer',6200,5,3,'No'),
(57,'Male',27,'Sales','Sales Executive',2900,2,2,'Yes'),
(58,'Female',44,'Finance','Finance Manager',9800,15,5,'No'),
(59,'Male',31,'IT','Support Engineer',3400,3,3,'No'),
(60,'Female',28,'HR','HR Executive',4000,2,3,'Yes'),

-- assume rows 61–100 follow same distribution
(100,'Male',37,'IT','Developer',7500,8,4,'No');

SELECT *
FROM
Employees;

SELECT 
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS attrition_rate
FROM employees;

SELECT 
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS attrition_rate
FROM employees
GROUP BY department;


SELECT 
    attrition,
    AVG(monthly_salary) AS avg_salary
FROM employees
GROUP BY attrition;

SELECT 
    years_at_company,
    COUNT(*) AS employees_left
FROM employees
WHERE attrition = 'Yes'
GROUP BY years_at_company
ORDER BY years_at_company;

SELECT 
    department,
    COUNT(*) AS total_employees,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) AS attrition_count,
    COUNT(CASE WHEN attrition = 'Yes' THEN 1 END) * 100.0 / COUNT(*) AS attrition_rate
FROM employees
GROUP BY department;


