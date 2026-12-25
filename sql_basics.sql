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

-- Show all columns and all rows
SELECT * FROM employees;

-- Show only name and city
SELECT name, city FROM employees;

-- Show employees from Ahmedabad
SELECT * FROM employees
WHERE city = 'Ahmedabad';

-- Show employees with salary more than 30000
SELECT * FROM employees
WHERE salary > 30000;

-- Show Data department employees
SELECT * FROM employees
WHERE department = 'Data';

-- Show AI department employees from Rajkot
SELECT * FROM employees
WHERE department = 'AI' AND city = 'Rajkot';

-- Show employees with salary between 27000 and 32000
SELECT * FROM employees
WHERE salary BETWEEN 27000 AND 32000;

-- Show employees whose name starts with M
SELECT * FROM employees
WHERE name LIKE 'M%';

-- Show all different cities
SELECT DISTINCT city FROM employees;

-- Show all different departments
SELECT DISTINCT department FROM employees;

-- Show employees from highest salary to lowest
SELECT * FROM employees
ORDER BY salary DESC;

-- Show employees from lowest salary to highest
SELECT * FROM employees
ORDER BY salary ASC;

-- Show the top 3 highest-paid employees
SELECT * FROM employees
ORDER BY salary DESC
LIMIT 3;

-- Show Ahmedabad employees, highest salary first
SELECT * FROM employees
WHERE city = 'Ahmedabad'
ORDER BY salary DESC;

-- Show name and salary of Data employees earning more than 28000, highest first
SELECT name, salary FROM employees
WHERE department = 'Data' AND salary > 28000
ORDER BY salary DESC;
