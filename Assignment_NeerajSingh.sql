-- Assignment 1: Database & Schema Setup
-- Database: company_db

-- Step 1: Create a New Database
CREATE DATABASE company_db;
USE company_db;

-- Step 2: Create Tables with Constraints

-- 2a. Create companies Table
CREATE TABLE companies (
    company_id INT PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL
);

-- 2b. Create departments Table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    company_id INT,
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

-- 2c. Create employees Table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    department_id INT,
    salary DECIMAL(15, 2) NOT NULL,
    hire_date DATE NOT NULL,
    manager_id INT,
    job_title VARCHAR(255) NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Step 3: Insert Sample Data

-- 3a. Insert Data into companies
INSERT INTO companies (company_id, company_name) VALUES
(1, 'TechCorp Solutions'),
(2, 'Global Industries Inc'),
(3, 'Innovation Labs Ltd'),
(4, 'Digital Dynamics Co'),
(5, 'Future Systems Group');

-- 3b. Insert Data into departments
INSERT INTO departments (department_id, department_name, company_id) VALUES
(101, 'Human Resources', 1),
(102, 'Engineering', 1),
(103, 'Marketing', 1),
(104, 'Finance', 1),
(201, 'Operations', 2),
(202, 'Sales', 2),
(203, 'Research & Development', 2),
(301, 'Information Technology', 3),
(302, 'Customer Service', 3),
(401, 'Product Management', 4),
(402, 'Quality Assurance', 4),
(501, 'Business Development', 5);

-- 3c. Insert Data into employees
INSERT INTO employees (employee_id, first_name, last_name, department_id, salary, hire_date, manager_id, job_title) VALUES
-- TechCorp Solutions employees
(1001, 'John', 'Smith', 101, 85000.00, '2020-01-15', NULL, 'HR Director'),
(1002, 'Sarah', 'Johnson', 101, 55000.00, '2021-03-10', 1001, 'HR Specialist'),
(1003, 'Michael', 'Davis', 102, 120000.00, '2019-06-20', NULL, 'Engineering Manager'),
(1004, 'Emily', 'Wilson', 102, 95000.00, '2020-08-05', 1003, 'Senior Software Engineer'),
(1005, 'Robert', 'Brown', 102, 75000.00, '2021-11-12', 1003, 'Software Engineer'),
(1006, 'Lisa', 'Anderson', 103, 70000.00, '2020-02-28', NULL, 'Marketing Manager'),
(1007, 'David', 'Taylor', 103, 50000.00, '2022-01-20', 1006, 'Marketing Coordinator'),
(1008, 'Jennifer', 'Martinez', 104, 90000.00, '2019-09-15', NULL, 'Finance Manager'),
(1009, 'James', 'Garcia', 104, 60000.00, '2021-07-08', 1008, 'Financial Analyst'),

-- Global Industries Inc employees
(2001, 'Christopher', 'Rodriguez', 201, 105000.00, '2018-12-01', NULL, 'Operations Director'),
(2002, 'Amanda', 'Lee', 201, 65000.00, '2020-04-15', 2001, 'Operations Specialist'),
(2003, 'Daniel', 'White', 202, 80000.00, '2019-10-30', NULL, 'Sales Manager'),
(2004, 'Michelle', 'Thompson', 202, 55000.00, '2021-05-22', 2003, 'Sales Representative'),
(2005, 'Kevin', 'Jackson', 203, 110000.00, '2018-08-10', NULL, 'R&D Director'),
(2006, 'Rachel', 'Harris', 203, 85000.00, '2020-12-03', 2005, 'Research Scientist'),

-- Innovation Labs Ltd employees
(3001, 'Matthew', 'Clark', 301, 95000.00, '2019-03-25', NULL, 'IT Manager'),
(3002, 'Nicole', 'Lewis', 301, 70000.00, '2021-09-18', 3001, 'System Administrator'),
(3003, 'Andrew', 'Walker', 302, 45000.00, '2020-11-07', NULL, 'Customer Service Manager'),
(3004, 'Stephanie', 'Hall', 302, 35000.00, '2022-02-14', 3003, 'Customer Service Rep'),

-- Digital Dynamics Co employees
(4001, 'Ryan', 'Allen', 401, 115000.00, '2018-05-12', NULL, 'Product Manager'),
(4002, 'Laura', 'Young', 401, 85000.00, '2020-07-26', 4001, 'Associate Product Manager'),
(4003, 'Brian', 'King', 402, 75000.00, '2019-12-15', NULL, 'QA Manager'),
(4004, 'Jessica', 'Wright', 402, 55000.00, '2021-10-05', 4003, 'QA Tester'),

-- Future Systems Group employees
(5001, 'Thomas', 'Lopez', 501, 100000.00, '2019-01-20', NULL, 'Business Development Director'),
(5002, 'Ashley', 'Hill', 501, 70000.00, '2020-06-12', 5001, 'Business Development Specialist');

-- Verification Queries
-- Display all tables and their data

SELECT 'Companies Table' as Table_Name;
SELECT * FROM companies;

SELECT 'Departments Table' as Table_Name;
SELECT * FROM departments;

SELECT 'Employees Table' as Table_Name;
SELECT * FROM employees;

-- Additional verification queries
SELECT 'Total Records Summary' as Summary;
SELECT 
    (SELECT COUNT(*) FROM companies) as Total_Companies,
    (SELECT COUNT(*) FROM departments) as Total_Departments,
    (SELECT COUNT(*) FROM employees) as Total_Employees;

-- Show table structure
DESCRIBE companies;
DESCRIBE departments;
DESCRIBE employees;