-- 01_create_tables.sql
-- Creates the four tables used in the Workforce Operations & Attrition Analytics project.
-- Run this script in the workforce_analytics database.

DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS employee_exits;
DROP TABLE IF EXISTS monthly_workforce;
DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employee_id VARCHAR(10) PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    job_level VARCHAR(50),
    location VARCHAR(50),
    gender VARCHAR(30),
    hire_date DATE NOT NULL,
    employment_status VARCHAR(20) NOT NULL,
    CONSTRAINT chk_employee_status CHECK (employment_status IN ('Active', 'Exited'))
);

CREATE TABLE monthly_workforce (
    snapshot_month DATE NOT NULL,
    employee_id VARCHAR(10) NOT NULL,
    department VARCHAR(50) NOT NULL,
    location VARCHAR(50),
    employment_status VARCHAR(20) NOT NULL,
    fte NUMERIC(4,2) NOT NULL DEFAULT 1.00,
    CONSTRAINT chk_monthly_status CHECK (employment_status IN ('Active', 'On Leave')),
    CONSTRAINT chk_fte CHECK (fte > 0 AND fte <= 1),
    CONSTRAINT pk_monthly_workforce PRIMARY KEY (snapshot_month, employee_id),
    CONSTRAINT fk_monthly_employee FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

CREATE TABLE employee_exits (
    exit_id VARCHAR(10) PRIMARY KEY,
    employee_id VARCHAR(10) NOT NULL,
    exit_date DATE NOT NULL,
    exit_type VARCHAR(20) NOT NULL,
    exit_reason VARCHAR(100),
    CONSTRAINT chk_exit_type CHECK (exit_type IN ('Voluntary', 'Involuntary')),
    CONSTRAINT fk_exit_employee FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

CREATE TABLE attendance (
    attendance_id VARCHAR(10) PRIMARY KEY,
    employee_id VARCHAR(10) NOT NULL,
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(30) NOT NULL,
    CONSTRAINT chk_attendance_status CHECK (attendance_status IN ('Present', 'Work From Home', 'Absent', 'Leave')),
    CONSTRAINT fk_attendance_employee FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

-- Helpful indexes for common joins and date filters.
-- Note: PRIMARY KEY columns are indexed automatically. Foreign key columns are NOT,
-- which is why attendance(employee_id) is indexed manually below.
-- idx_monthly_workforce_month is technically redundant, because the composite primary key
-- (snapshot_month, employee_id) already starts with snapshot_month. It is kept for clarity.
-- Import order: employees first, then the other three tables (foreign keys).
CREATE INDEX idx_monthly_workforce_month ON monthly_workforce(snapshot_month);
CREATE INDEX idx_employee_exits_date ON employee_exits(exit_date);
CREATE INDEX idx_attendance_date ON attendance(attendance_date);
CREATE INDEX idx_attendance_employee ON attendance(employee_id);
