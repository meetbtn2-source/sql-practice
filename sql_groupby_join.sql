CREATE TABLE employees (
    id INT,
    name VARCHAR(50),
    city VARCHAR(50),
    department VARCHAR(50),
    salary INT
);

INSERT INTO employees VALUES
(1, 'Meet', 'Ahmedabad', 'Data', 30000),
(2, 'Rahul', 'Rajkot', 'Data', 28000),
(3, 'Priya', 'Ahmedabad', 'AI', 35000),
(4, 'Amit', 'Surat', 'Sales', 25000),
(5, 'Sneha', 'Rajkot', 'AI', 32000),
(6, 'Kiran', 'Ahmedabad', 'Data', 27000),
(7, 'Neha', 'Vadodara', 'Sales', 26000),
(8, 'Arjun', 'Rajkot', 'Data', 31000);

CREATE TABLE departments (
    department VARCHAR(50),
    manager VARCHAR(50)
);

INSERT INTO departments VALUES
('Data', 'Rohan'),
('AI', 'Kavita'),
('Sales', 'Vikram');

--Count total employees
SELECT COUNT(*) AS total_employees FROM employees;

--Total salary of all employees
SELECT SUM(salary) AS total_salary FROM employees;

--Average salary
SELECT AVG(salary) AS avg_salary FROM employees;

--Highest and lowest salary
SELECT MAX(salary) AS highest_salary, MIN(salary) AS lowest_salary
FROM employees;

--Count employees in each department
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;

--Employee name, department and manager for all employees
SELECT e.name, e.department, d.manager
FROM employees e
JOIN departments d
  ON e.department = d.department;

--Name and manager of Data department employees only
SELECT e.name, d.manager
FROM employees e
JOIN departments d
  ON e.department = d.department
WHERE e.department = 'Data';

--Average salary of each department
SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;

--Departments where total salary is more than 60000
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
HAVING SUM(salary) > 60000;

--Name, salary and manager of the highest-paid employee
SELECT e.name, e.salary, d.manager
FROM employees e
JOIN departments d
  ON e.department = d.department
ORDER BY e.salary DESC LIMIT 1;
