CREATE DATABASE miniprj ;
USE miniprj;

CREATE TABLE Department (
dept_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
dept_name VARCHAR (100 ) NOT NULL,
location VARCHAR(100) );

CREATE TABLE Employee (
emp_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
emp_name VARCHAR (100 ) NOT NULL,
gender  INT DEFAULT 1,
birth_date DATE,
salary DECIMAL ,
dept_id INT ,
FOREIGN KEY(dept_id)  REFERENCES Department(dept_id) ON UPDATE CASCADE);

CREATE TABLE Project  (
project_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL ,
project_name VARCHAR(150) NOT NULL ,
emp_id INT ,
FOREIGN KEY (emp_id) REFERENCES Employee (emp_id),
start_date DATE DEFAULT (CURRENT_DATE),
end_date DATE 
);

ALTER TABLE Employee
ADD email VARCHAR(100) UNIQUE;

ALTER TABLE Project
MODIFY project_name VARCHAR(200);

ALTER TABLE Project
ADD CONSTRAINT end_date CHECK (end_date >= start_date);

INSERT INTO Department(dept_name,location)
VALUES ('IT','HA NOI'),
('HR', 'HCM '),
('Marketing',' Da Nang ');

INSERT INTO Employee (emp_name,gender,bỉth_date,salary,dept_id,email)
VALUES ('Nguyen Van A ',1,1900-01-1,1,'a@gmail.com'),
('Nguyen Van A ',1,1900-01-15,1,'b@gmail.com'),
('Nguyen Van A ',1,1900-01-15,2,'c@gmail.com'),
('Nguyen Van A ',1,1900-01-15,3,'d@gmail.com');

INSERT INTO Project(project_id,project_name,emp_id,start_date,end_date)
VALUES (101,'Website Redesign',1,2024-01-01,2024-06-01),
(102,'Recruitment System',1,2024-01-01,2024-06-01),
(103,'Website Campaign',4,2024-03-01,NULL);

UPDATE Employee
SET salary =salary+200;

UPDATE Project 
SET end_date=2024-12-31
WHERE project_id =103;

SET SQL_SAFE_UPDATES = 0;
DELETE   FROM Project
WHERE start_date < 2024-02-01;

SELECT emp_name,
       email,
       CASE 
           WHEN gender = 1 THEN 'Nam'
           WHEN gender = 0 THEN 'Nữ'
       END AS gender_name
FROM Employee;

SELECT e.emp_name, e.salary, d.dept_name
FROM Employee e
INNER JOIN Department d ON e.dept_id = d.dept_id;

SELECT emp_name, salary
FROM Employee
ORDER BY salary DESC
LIMIT 2;

SELECT d.dept_name, COUNT(e.emp_id) AS num_employees
FROM Employee e
JOIN Department d ON e.dept_id = d.dept_id
GROUP BY d.dept_name
HAVING COUNT(e.emp_id) >= 2;












