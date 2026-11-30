CREATE DATABASE Employees;
SHOW databases;
USE Employees;
DROP TABLE Employees;
CREATE TABLE Employees(
emp_id INT PRIMARY KEY,
name VARCHAR(50),
department VARCHAR(50),
salary INT,
city VARCHAR(50),
experience INT,
age INT
);
INSERT INTO Employees
(emp_id,name,department,salary,city,experience,age)
VALUES
(1, 'Anu','IT',45000,'Hyderabad',2,24),
(2, 'Ravi','HR',38000,'Warangal',3,26),
(3, 'Sana','IT',60000,'Hyderabad',5,28),
(4,'Rahul','Finance',52000,'pune',4,27),
(5, 'Priya','IT',70000,'Chennai',6,30),
(6, 'Arjun','HR',42000,'Hyderabad',2,25),
(7, 'Neha','Finance',65000,'pune',5,25),
(8,'Kiran','IT',55000,'Warangal',3,26),
(9,'Divya','HR',48000, 'Chennai',4,27),
(10, 'Varun','Finance',75000,'Hyderabad',7,32);
SELECT*FROM Employees;
SELECT name,salary FROM Employees;
SELECT*FROM Employees WHERE department = 'IT';
SELECT * FROM Employees WHERE salary>50000;
SELECT*FROM Employees WHERE city = 'Hyderabad';
SELECT * FROM Employees WHERE experience>3;
SELECT *FROM Employees order by salary ASC;
SELECT *FROM Employees order by salary DESC;
SELECT * FROM Employees WHERE salary BETWEEN 45000 AND 60000;
SELECT * FROM Employees WHERE department in ('IT','Finance');
SELECT * FROM Employees WHERE city != 'Hyderabad';
SELECT * FROM Employees WHERE age >=28;
SELECT * FROM employees where name LIKE 'A%';
SELECT * FROM employees where name LIKE '%a';
SELECT * FROM employees where department = 'IT' AND salary >50000;
SELECT * FROM employees where city = 'Hyderabad' OR experience >5;
SELECT * FROM employees where salary >40000 order by salary desc;
SELECT * FROM Employees ORDER BY salary desc LIMIT 3;
SELECT * FROM employees where salary between 45000 AND 65000;
SELECT COUNT(*) AS total_employees FROM Employees; 
SELECT AVG(salary) AS total_salary FROM employees;
SELECT SUM(salary) AS total_salary from employees;
SELECT MAX(salary) AS total_salary from employees;
SELECT MIN(salary) AS total_salary from employees;
SELECT department, count(*) AS employee_count FROM employees 
GROUP BY department;
SELECT department, AVG(salary) AS average_salary FROM employees
GROUP BY department;
SELECT department, AVG(salary) AS average_salary FROM employees
GROUP BY department
HAVING AVG(salary)>50000;
SELECT department,
count(*) AS employee_count,
AVG(salary) AS average_salary,
MAX(salary) AS highest_salary
FROM employees Group by department;
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary<(
SELECT MAX(salary) FROM employees);
SELECT * FROM employees WHERE salary > (SELECT avg(salary)
FROM employees );
SELECT * FROM Employees WHERE salary = ( SELECT MAX(salary) FROM employees );
SELECT * FROM employees WHERE salary > (SELECT AVG(salary) FROM employees WHERE department = 'IT' );
SELECT * FROM employees WHERE experience > 3 AND salary > 50000 ;
SELECT department , count(*) AS employee_count FROM employees
GROUP BY department
ORDER BY employee_count DESC 
LIMIT 1;
SELECT city, AVG(salary)  FROM employees GROUP BY city
HAVING AVG(salary) > 50000;
SELECT name,salary ,
       CASE
           WHEN salary >= 60000 THEN 'high'
           WHEN salary >= 45000 THEN 'medium'
           ELSE 'low'
           END AS salary_level
     from employees;
     SELECT name,experience ,
     CASE 
     WHEN experience >=5 then 'SENIOR'
     when experience >=3 THEN 'MID'
     ELSE 'JUNIOR'
     END AS experience_level
     from employees;
     SELECT e.name, e.department, e.salary
     FROM employees e
     WHERE e.salary > (
        SELECT AVG(e2.salary)
        from employees e2
        WHERE e2.department = e.department
        );
SELECT department, SUM(salary) FROM employees
group by department
HAVING SUM(salary) > 150000;
SELECT name,salary FROM employees
WHERE salary > (
SELECT AVG(salary)
FROM employees);
SELECT AVG(salary) from employees;
SELECT department, count(*) FROM employees
group by department;
SELECT department, count(*) FROM employees
group by department
HAVING AVG(salary) > 50000;
SELECT name,salary,department From employees
WHERE salary < (
SELECT AVG(salary)  FROM employees
WHERE department = 'IT'
);
SELECT department, MAX(salary) FROM employees GROUP BY department; 
CREATE TABLE departments(
department VARCHAR(50) PRIMARY KEY, 
manager VARCHAR(50) 
);
INSERT INTO departments (department,manager) VALUES 
('IT','Krishna'),('HR','Anitha'),('Finance','Ramesh');
SELECT * FROM departments;
SELECT e.name, e.department, d.manager 
from employees e
 JOIN Departments d
ON e.department = d.department;
SELECT e.name, e.department, d.manager 
from employees e
 JOIN Departments d
ON e.department = d.department
WHERE e.department = 'IT';
SELECT e.name,e.salary,e.department
FROM employees e
JOIN Departments d
 ON e.department = d.department
 WHERE e.salary > 50000;
 SELECT d.manager,count(e.emp_id) from employees e
 JOIN departments d 
 ON e.department = d.department
 GROUP BY d.manager;
SELECT d.manager, AVG(e.salary)
from employees e
 JOIN Departments d
ON e.department = d.department
GROUP BY d.manager;
SELECT e.name, e.department, d.manager 
from employees e
INNER JOIN Departments d
ON e.department = d.department;
SELECT e.name,e.salary
FROM employees e 
INNER JOIN Departments d
ON e.department = d.department
WHERE d.manager = 'Krishna';
SELECT e.name, e.department, d.manager 
from employees e
INNER JOIN Departments d
ON e.department = d.department
WHERE e.salary > 50000;

SELECT d.manager, COUNT(emp_id)
from Departments d
INNER JOIN employees e
ON e.department = d.department
GROUP BY d.manager;
SELECT e.name,e.department,e.salary
FROM employees e
JOIN departments d
on  e.department = d.department;
SELECT e.name, d.manager
FROM employees e
LEFT JOIN departments d
ON e.department = d.department
WHERE e.department = "IT";
SELECT department, COUNT(emp_id)
FROM employees
GROUP BY department;
SELECT department, AVG(salary)
FROM employees
GROUP BY department;
SELECT department, AVG(salary)
FROM employees 
GROUP BY department
HAVING AVG(salary) > 50000;
SELECT e.name
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department
WHERE d.manager = 'Ramesh';
SELECT e.name,e.salary
FROM Employees e
INNER JOIN Departments d
ON e.department = d.department
WHERE d.manager = 'Ramesh';
SELECT e.name,e.salary,e.department,d.manager
FROM Employees e
INNER JOIN departments d
ON e.department = d.department
ORDER BY e.salary DESC;
SELECT department, MAX(salary)
FROM employees
GROUP BY department;
SELECT e.name,e.salary,d.manager
FROM employees e
INNER JOIN departments d
ON e.department = d.department
WHERE e.salary <(
SELECT avg(salary)
FROM employees);
SELECT d.manager,COUNT(e.emp_id)
FROM departments d
INNER JOIN Employees e
ON d.department = e.department
GROUP BY d.manager 
HAVING COUNT(e.emp_id)>3  