-- 01_create_tables.sql
-- PostgreSQL schema for the synthetic workforce analytics project.

DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS employee_exits;
DROP TABLE IF EXISTS monthly_workforce;
DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employee_id VARCHAR(10) PRIMARY KEY,
    department VARCHAR(50) NOT NULL,
    job_role VARCHAR(60),
    location VARCHAR(40),
    hire_date DATE,
    employment_type VARCHAR(20),
    monthly_salary NUMERIC(10,2)
);

CREATE TABLE monthly_workforce (
    snapshot_month DATE NOT NULL,
    employee_id VARCHAR(10) NOT NULL,
    department VARCHAR(50),
    location VARCHAR(40),
    job_role VARCHAR(60),
    monthly_salary NUMERIC(10,2),
    PRIMARY KEY (snapshot_month, employee_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE employee_exits (
    employee_id VARCHAR(10) PRIMARY KEY,
    exit_date DATE,
    exit_type VARCHAR(40),
    exit_reason VARCHAR(50),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

CREATE TABLE attendance (
    attendance_date DATE NOT NULL,
    employee_id VARCHAR(10) NOT NULL,
    attendance_status VARCHAR(20) NOT NULL,
    scheduled_hours NUMERIC(5,2),
    actual_hours NUMERIC(5,2),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- Import CSV files after creating the tables.
-- In pgAdmin: right-click table > Import/Export Data.
-- Import with header = Yes and date format YYYY-MM-DD.
