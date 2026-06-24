-- =======================================================
-- HR MANAGEMENT SYSTEM
-- =======================================================

-- create database
CREATE DATABASE HR_Management_System;
use HR_Management_System;

-- =======================================================
-- 1. DEPARTMENT TABLE
-- =======================================================
CREATE TABLE department (
		dept_id INT PRIMARY KEY AUTO_INCREMENT,
        dept_name VARCHAR(100),
        dept_location VARCHAR(50),
        dept_head VARCHAR(30),
        dept_status VARCHAR(20)
        );
INSERT INTO department
(dept_name, dept_location, dept_head, dept_status)
VALUES
('it', 'chennai', 'Ramya', 'Active'),
('hr', 'mumbai', 'Sibi', 'Active'),
('finance', 'Bangalore', 'Kavin', 'Active'),
('marketing', 'chennai', 'Venba', 'Active'),
('sales', 'trichy', 'Ramki', 'Active'),
('Operations', 'Hyderabad', 'Arun', 'Active'),
('Administration', 'Coimbatore', 'Priya', 'Active'),
('Customer Support', 'Pune', 'Rahul', 'Active'),
('Research & Development', 'Bangalore', 'Deepika', 'Active'),
('Quality Assurance', 'Chennai', 'Vignesh', 'Active'),
('Business Development', 'Mumbai', 'Harini', 'Active'),
('Procurement', 'Delhi', 'Suresh', 'Active'),
('Legal', 'Chennai', 'Janani', 'Active'),
('Training & Development', 'Bangalore', 'Gayathri', 'Active'),
('Corporate Communications', 'Hyderabad', 'Karthik', 'Active');
select * from department;


-- =======================================================
-- 2.DESIGNATION TABLE        
-- =======================================================
CREATE TABLE designation (
			desig_id INT PRIMARY KEY AUTO_INCREMENT,
            desig_name VARCHAR(100),
            desig_level VARCHAR(20),
            basic_salary DECIMAL,
            dept_id INT, FOREIGN KEY (dept_id) REFERENCES department(dept_id)
            );
INSERT INTO designation 
(desig_name, desig_level, basic_salary, dept_id)
VALUES
('Software Engineer', 'L1', 30000, 1),
('Senior Developer', 'L2', 50000, 1),
('HR Executive', 'L1', 28000, 2),
('HR Manager', 'L3', 60000, 2),
('Finance Analyst', 'L2', 45000, 3),
('Accountant', 'L1', 35000, 3),
('Marketing Executive', 'L1', 30000, 4),
('Marketing Manager', 'L3', 65000, 4),
('Sales Manager', 'L3', 70000, 4),
('System Administrator', 'L2', 48000, 1),
('Database Administrator', 'L3', 75000, 5),
('Network Engineer', 'L2', 50000, 1),
('Recruitment Specialist', 'L2', 42000, 2),
('Training Coordinator', 'L2', 40000, 2),
('Finance Manager', 'L3', 80000, 3),
('Payroll Executive', 'L1', 34000, 3),
('Business Analyst', 'L2', 55000, 1),
('Digital Marketing Specialist', 'L2', 45000, 4),
('Content Writer', 'L1', 28000, 4),
('Chief Accountant', 'L3', 70000, 3),
('Sales Executive', 'L1', 32000, 5),
('Team Lead', 'L3', 70000, 3),
('Project Manager', 'L4', 90000, 5);
select * from designation;

-- =======================================================
-- 3. EMPLOYEE Table 
-- =======================================================
CREATE TABLE employee (
			emp_id INT PRIMARY KEY AUTO_INCREMENT,
			emp_name VARCHAR (50),
			gender VARCHAR (10),
			email	VARCHAR (100) UNIQUE,
			phone_no VARCHAR (15) UNIQUE,	
			dob DATE,
			join_date DATE,
			salary DECIMAL,
			dept_id	INT, FOREIGN KEY (dept_id)REFERENCES department(dept_id),
            desig_id INT, FOREIGN KEY (desig_id)REFERENCES designation(desig_id)
            );
            
INSERT INTO employee
(emp_name, gender, email, phone_no, dob, join_date, salary, dept_id,desig_id)
VALUES
('Ramya','Female','ramya@gmail.com','9876532685','2002-10-17','2026-05-01',100000,1,1),
('Sibiraj','Male','sibiraj@gmail.com','9876532686','2001-02-15','2025-01-10',50000,2,3),
('Ramki','Male','ramki@gmail.com','9876532687','2000-06-20','2024-03-15',55000,5,6),
('Rajasri','Female','rajasri@gmail.com','9876532688','2002-08-10','2025-07-01',48000,11,7),
('Isai','Female','isai@gmail.com','9876532689','2001-11-25','2024-09-20',52000,3,9),
('Raji','Female','raji@gmail.com','9876532690','2000-04-18','2023-12-05',60000,4,2),
('Kavin','Male','kavin@gmail.com','9876543220','2001-03-12','2025-01-15',45000,14,8),
('Venba','Female','venba@gmail.com','9876543221','2002-07-22','2025-02-10',50000,4,10),
('Athik','Male','athik@gmail.com','9876543222','2000-11-08','2024-08-20',55000,5,6),
('Rithik','Male','rithik@gmail.com','9876543223','2001-02-18','2025-03-01',48000,4,9),
('Kavinraj','Male','kavinraj@gmail.com','9876543210','2001-03-12','2025-01-15',45000,6,1),
('Nivetha','Female','nivetha@gmail.com','9876543211','2000-07-22','2024-05-10',50000,2,5),
('Praveen','Male','praveen@gmail.com','9876543212','1999-11-08','2023-08-20',55000,3,3),
('Keerthana','Female','keerthana@gmail.com','9876543213','2002-02-18','2025-03-01',48000,8,7),
('Vignesh','Male','vignesh@gmail.com','9876543214','2000-09-25','2024-06-15',60000,2,6),
('Harini','Female','harini@gmail.com','9876543215','2001-05-30','2025-02-12',47000,3,8),
('Ashwin','Male','ashwin@gmail.com','9876543216','1998-12-10','2022-11-05',65000,5,10),
('Deepika','Female','deepika@gmail.com','9876543217','2002-04-05','2025-04-18',49000,1,5),
('Gokul','Male','gokul@gmail.com','9876543218','1999-08-14','2023-09-25',58000,3,2),
('Janani','Female','janani@gmail.com','9876543219','2001-10-20','2024-12-01',52000,2,6),
('Pavithra','Female','pavithra@gmail.com','9876543224','2002-03-08','2025-01-05',50000,1,4),
('Arun','Male','arun@gmail.com','9876543225','2000-06-15','2024-02-10',54000,2,4),
('Priya','Female','priya@gmail.com','9876543226','2001-09-22','2025-03-18',49000,10,3),
('Rahul','Male','rahul@gmail.com','9876543227','1999-12-05','2023-07-20',61000,3,2),
('Meena','Female','meena@gmail.com','9876543228','2002-01-30','2025-01-25',47000,13,2),
('Sanjay','Male','sanjay@gmail.com','9876543229','1998-08-12','2022-11-15',68000,3,4),
('Divya','Female','divya@gmail.com','9876543230','2001-04-08','2024-09-05',51000,9,1),
('Suresh','Male','suresh@gmail.com','9876543231','2000-10-18','2023-06-12',59000,6,1),
('Kavya','Female','kavya@gmail.com','9876543232','2002-05-27','2025-04-10',48000,6,7),
('Vijay','Male','vijay@gmail.com','9876543233','1997-11-09','2021-12-01',72000,2,10),
('Gayathri','Female','gayathri@gmail.com','9876543234','2001-07-14','2024-08-22',50000,1,2),
('Aarthi','Female','aarthi@gmail.com','9876543235','2001-06-12','2025-05-15',52000,10,1),
('Manoj','Male','manoj@gmail.com','9876543236','2000-09-18','2024-07-10',58000,8,4),
('Sneha','Female','sneha@gmail.com','9876543237','2002-02-25','2025-02-20',49000,3,5),
('Karthik','Male','karthik@gmail.com','9876543238','1999-11-30','2023-10-05',62000,6,8),
('Anitha','Female','anitha@gmail.com','9876543239','2001-04-17','2024-12-12',51000,11,2),
('Naveen','Male','naveen@gmail.com','9876543240','2000-08-09','2024-06-18',55000,2,3),
('Swathi','Female','swathi@gmail.com','9876543241','2002-01-14','2025-03-22',48000,15,6),
('Dinesh','Male','dinesh@gmail.com','9876543242','1998-12-21','2023-05-30',67000,4,10),
('Lavanya','Female','lavanya@gmail.com','9876543243','2001-07-08','2024-09-14',50000,15,7),
('Bharath','Male','bharath@gmail.com','9876543244','1999-03-11','2023-11-25',61000,2,9),
('Monika','Female','monika@gmail.com','9876543245','2002-05-28','2025-04-08',47000,7,5),
('Rakesh','Male','rakesh@gmail.com','9876543246','2000-10-06','2024-01-16',56000,4,8),
('Shalini','Female','shalini@gmail.com','9876543247','2001-12-19','2025-01-28',49000,8,3),
('Surya','Male','surya@gmail.com','9876543248','1998-06-22','2022-08-15',70000,2,10),
('Nandhini','Female','nandhini@gmail.com','9876543249','2002-03-09','2025-05-02',50000,7,6),
('Prakash','Male','prakash@gmail.com','9876543250','1999-01-15','2023-04-20',64000,4,9),
('Rekha','Female','rekha@gmail.com','9876543251','2001-08-27','2024-10-10',51000,1,4),
('Yogesh','Male','yogesh@gmail.com','9876543252','2000-05-13','2024-03-12',57000,7,7),
('Akshaya','Female','akshaya@gmail.com','9876543253','2002-09-04','2025-02-14',48000,3,2),
('Madhan','Male','madhan@gmail.com','9876543254','1998-11-17','2022-12-05',69000,4,10);
select* from employee;


-- =======================================================
-- 4.ATTENDANCE TABLE 
-- =======================================================
CREATE TABLE attendance(
    att_id INT PRIMARY KEY AUTO_INCREMENT,
	emp_id INT, FOREIGN KEY (emp_id) REFERENCES employee(emp_id),
    att_date DATE,
    check_in_time TIME,
    check_out_time TIME,
    att_status VARCHAR(20),
    working_hours DECIMAL(5,2),
	overtime_hours DECIMAL(5,2)
);
INSERT INTO attendance 
(emp_id, att_date, check_in_time, check_out_time, att_status, working_hours, overtime_hours)
VALUES
(1,'2026-06-01','09:00:00','18:00:00','Present',9.00,1.00),
(2,'2026-06-01','09:10:00','18:00:00','Present',8.50,0.50),
(3,'2026-06-01','09:20:00','18:00:00','Present',8.25,0.25),
(4,'2026-06-01','09:05:00','18:10:00','Present',9.00,1.00),
(5,'2026-06-01','09:30:00','18:00:00','Present',8.00,0.00),
(6,'2026-06-01','09:00:00','18:30:00','Present',9.50,1.50),
(7,'2026-06-01','09:45:00','18:00:00','Late',8.25,0.25),
(8,'2026-06-01',NULL,NULL,'Absent',0.00,0.00),
(9,'2026-06-01','09:00:00','13:00:00','Half Day',4.00,0.00),
(10,'2026-06-01','08:50:00','18:15:00','Present',9.25,1.25),
(11,'2026-06-01','09:05:00','18:00:00','Present',8.92,0.00),
(12,'2026-06-01',NULL,NULL,'Leave',0.00,0.00),
(13,'2026-06-01','09:20:00','18:05:00','Late',8.75,0.00),
(14,'2026-06-01','08:55:00','19:00:00','Present',10.08,2.08),
(15,'2026-06-01','09:00:00','18:00:00','WFH',9.00,1.00),
(16,'2026-06-01','09:10:00','18:20:00','Present',9.17,1.17),
(17,'2026-06-01',NULL,NULL,'Absent',0.00,0.00),
(18,'2026-06-01','09:00:00','17:00:00','Half Day',8.00,0.00),
(19,'2026-06-01','09:15:00','18:10:00','Present',8.92,0.00),
(20,'2026-06-01','09:30:00','18:30:00','Late',9.00,1.00),
(21,'2026-06-01','08:45:00','18:45:00','Present',10.00,2.00),
(22,'2026-06-01',NULL,NULL,'Leave',0.00,0.00),
(23,'2026-06-01','09:05:00','18:00:00','Present',8.92,0.00),
(24,'2026-06-01','09:25:00','18:00:00','Late',8.58,0.00),
(25,'2026-06-01','09:00:00','18:00:00','WFH',9.00,1.00),
(26,'2026-06-01','09:10:00','18:30:00','Present',9.33,1.33),
(27,'2026-06-01',NULL,NULL,'Absent',0.00,0.00),
(28,'2026-06-01','08:50:00','18:20:00','Present',9.50,1.50),
(29,'2026-06-01','09:00:00','18:00:00','Present',9.00,1.00),
(30,'2026-06-01','09:40:00','18:00:00','Late',8.33,0.00);
select * from attendance;


-- =======================================================
-- 5.LEAVE REQUEST TABLE
-- =======================================================
CREATE TABLE leave_request (
    leave_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT, FOREIGN KEY(emp_id) REFERENCES employee(emp_id),
    leave_type VARCHAR(50) ,
    start_date DATE ,
    end_date DATE ,
    status VARCHAR(20) 
);
INSERT INTO leave_request
(emp_id, leave_type, start_date, end_date, status)
VALUES
(13,'Sick Leave','2026-01-02','2026-01-04','Approved'),
(16,'Casual Leave','2026-01-05','2026-01-05','Approved'),
(12,'Earned Leave','2026-01-10','2026-01-12','Pending'),
(2,'Sick Leave','2026-01-15','2026-01-16','Rejected'),
(1,'Casual Leave','2026-01-18','2026-01-18','Approved'),
(27,'Sick Leave','2026-01-20','2026-01-22','Pending'),
(11,'Earned Leave','2026-01-25','2026-01-27','Approved'),
(5,'Sick Leave','2026-01-20','2026-01-22','Approved'),
(8,'Casual Leave','2026-01-25','2026-01-25','Approved'),
(10,'Earned Leave','2026-02-01','2026-02-05','Pending'),
(15,'Sick Leave','2026-02-03','2026-02-04','Approved'),
(18,'Casual Leave','2026-02-10','2026-02-10','Rejected'),
(20,'Maternity Leave','2026-02-15','2026-03-15','Approved'),
(22,'Earned Leave','2026-02-18','2026-02-20','Approved'),
(25,'Sick Leave','2026-02-22','2026-02-23','Pending'),
(27,'Casual Leave','2026-03-01','2026-03-01','Approved'),
(30,'Earned Leave','2026-03-05','2026-03-08','Approved'),
(33,'Sick Leave','2026-03-10','2026-03-12','Rejected'),
(35,'Casual Leave','2026-03-15','2026-03-15','Approved'),
(38,'Earned Leave','2026-03-18','2026-03-22','Pending'),
(40,'Sick Leave','2026-03-25','2026-03-26','Approved'),
(42,'Casual Leave','2026-04-01','2026-04-01','Approved'),
(45,'Earned Leave','2026-04-05','2026-04-10','Approved'),
(47,'Sick Leave','2026-04-12','2026-04-13','Pending'),
(50,'Casual Leave','2026-04-18','2026-04-18','Approved'),
(12,'Paternity Leave','2026-04-20','2026-04-27','Approved'),
(28,'Earned Leave','2026-04-25','2026-04-30','Rejected'),
(14,'Casual Leave','2026-02-01','2026-02-01','Approved');
select * from leave_request;

-- =======================================================
-- 6.LEAVE TABLE
-- =======================================================
CREATE TABLE leave_table (
		leave_id INT PRIMARY KEY AUTO_INCREMENT,
        emp_id INT, FOREIGN KEY(emp_id) REFERENCES employee(emp_id),
        leave_type VARCHAR(20),
        from_date DATE,
        to_date DATE,
        no_of_days INT,
        reason VARCHAR(100),
		leave_status VARCHAR(20),
        applied_date DATE
);

INSERT INTO leave_table 
(emp_id, leave_type, from_date, to_date, no_of_days, reason,leave_status, applied_date)
VALUES
(1, 'Sick Leave', '2026-06-01', '2026-06-02', 2, 'Fever', 'Approved', '2026-05-30'),
(3, 'Casual Leave', '2026-06-03', '2026-06-03', 1, 'Personal work', 'Pending', '2026-06-01'),
(19, 'Earned Leave', '2026-06-05', '2026-06-07', 3, 'Family function', 'Approved', '2026-06-01'),
(9, 'Sick Leave', '2026-06-02', '2026-06-02', 1, 'Headache', 'Rejected', '2026-06-01'),
(5, 'Casual Leave', '2026-06-06', '2026-06-06', 1, 'Travel', 'Approved', '2026-06-02'),
(6, 'Sick Leave', '2026-06-08', '2026-06-09', 2, 'Viral fever', 'Pending', '2026-06-05'),
(23, 'Earned Leave', '2026-06-10', '2026-06-12', 3, 'Marriage', 'Approved', '2026-06-03'),
(21, 'Casual Leave', '2026-06-11', '2026-06-11', 1, 'Out of station', 'Approved', '2026-06-06'),
(18, 'Casual Leave', '2026-06-14', '2026-06-14', 1, 'Personal reason', 'Approved', '2026-06-08'),
(8, 'Earned Leave', '2026-06-10', '2026-06-12', 3, 'Vacation', 'Approved', '2026-06-05'),
(10, 'Casual Leave', '2026-06-11', '2026-06-11', 1, 'Personal work', 'Approved', '2026-06-09'),
(12, 'Sick Leave', '2026-06-13', '2026-06-14', 2, 'Food poisoning', 'Pending', '2026-06-11'),
(15, 'Earned Leave', '2026-06-15', '2026-06-18', 4, 'Family trip', 'Approved', '2026-06-10'),
(18, 'Casual Leave', '2026-06-16', '2026-06-16', 1, 'Bank work', 'Rejected', '2026-06-14'),
(20, 'Sick Leave', '2026-06-17', '2026-06-18', 2, 'Migraine', 'Approved', '2026-06-15'),
(22, 'Earned Leave', '2026-06-20', '2026-06-22', 3, 'Marriage function', 'Approved', '2026-06-15'),
(24, 'Casual Leave', '2026-06-21', '2026-06-21', 1, 'Personal reason', 'Pending', '2026-06-19'),
(26, 'Sick Leave', '2026-06-23', '2026-06-24', 2, 'Fever', 'Approved', '2026-06-21'),
(28, 'Earned Leave', '2026-06-25', '2026-06-28', 4, 'Vacation', 'Approved', '2026-06-20'),
(30, 'Casual Leave', '2026-06-26', '2026-06-26', 1, 'Festival', 'Approved', '2026-06-24'),
(32, 'Sick Leave', '2026-06-27', '2026-06-28', 2, 'Cold and cough', 'Pending', '2026-06-25'),
(35, 'Earned Leave', '2026-07-01', '2026-07-05', 5, 'Family vacation', 'Approved', '2026-06-25'),
(38, 'Casual Leave', '2026-07-03', '2026-07-03', 1, 'Medical appointment', 'Approved', '2026-07-01'),
(40, 'Sick Leave', '2026-07-04', '2026-07-05', 2, 'Health issue', 'Rejected', '2026-07-02'),
(42, 'Earned Leave', '2026-07-06', '2026-07-08', 3, 'Religious function', 'Approved', '2026-07-03'),
(45, 'Casual Leave', '2026-07-10', '2026-07-10', 1, 'Personal work', 'Pending', '2026-07-08'),
(48, 'Sick Leave', '2026-07-12', '2026-07-13', 2, 'Viral infection', 'Approved', '2026-07-10'),
(50, 'Earned Leave', '2026-07-15', '2026-07-19', 5, 'Tour', 'Approved', '2026-07-10');
select * from leave_table;

-- =======================================================
-- 7.PAYROLL TABLE
-- =======================================================
CREATE TABLE payroll (
		payroll_id INT PRIMARY KEY AUTO_INCREMENT,
		emp_id INT, FOREIGN KEY (emp_id) REFERENCES employee(emp_id),
		basic_salary DECIMAL,
		deductions DECIMAL,
		net_salary DECIMAL,
		pay_month VARCHAR(20),
        payment_date DATE,
		payment_status VARCHAR(20)
);

INSERT INTO payroll 
(emp_id, basic_salary, deductions, net_salary, pay_month, payment_date, payment_status)
VALUES
(1, 100000, 5000, 95000, '2026-06', '2026-06-30', 'Paid'),
(2, 50000, 2500, 47500, '2026-06', '2026-06-30', 'Pending'),
(3, 55000, 2750, 52250, '2026-06', '2026-06-30', 'Paid'),
(4, 48000, 2400, 45600, '2026-06', '2026-06-30', 'Pending'),
(5, 52000, 2600, 49400, '2026-06', '2026-06-30', 'Paid'),
(6, 60000, 3000, 57000, '2026-06', '2026-06-30', 'Paid'),
(7, 45000, 2250, 42750, '2026-06', '2026-06-30', 'Pending'),
(8, 50000, 2500, 47500, '2026-06', '2026-06-30', 'Paid'),
(9, 55000, 2750, 52250, '2026-06', '2026-06-30', 'Pending'),
(10, 48000, 2400, 45600, '2026-06', '2026-06-30', 'Paid'),
(11, 45000, 2250, 42750, '2026-06', '2026-06-30', 'Paid'),
(12, 50000, 2500, 47500, '2026-06', '2026-06-30', 'Pending'),
(13, 55000, 2750, 52250, '2026-06', '2026-06-30', 'Paid'),
(14, 48000, 2400, 45600, '2026-06', '2026-06-30', 'Pending'),
(15, 60000, 3000, 57000, '2026-06', '2026-06-30', 'Paid'),
(16, 47000, 2350, 44650, '2026-06', '2026-06-30', 'Paid'),
(17, 65000, 3250, 61750, '2026-06', '2026-06-30', 'Pending'),
(18, 49000, 2450, 46550, '2026-06', '2026-06-30', 'Paid'),
(19, 58000, 2900, 55100, '2026-06', '2026-06-30', 'Paid'),
(20, 52000, 2600, 49400, '2026-06', '2026-06-30', 'Pending'),
(21, 50000, 2500, 47500, '2026-06', '2026-06-30', 'Paid'),
(22, 54000, 2700, 51300, '2026-06', '2026-06-30', 'Paid'),
(23, 49000, 2450, 46550, '2026-06', '2026-06-30', 'Pending'),
(24, 61000, 3050, 57950, '2026-06', '2026-06-30', 'Paid'),
(25, 47000, 2350, 44650, '2026-06', '2026-06-30', 'Paid'),
(26, 68000, 3400, 64600, '2026-06', '2026-06-30', 'Pending'),
(27, 51000, 2550, 48450, '2026-06', '2026-06-30', 'Paid'),
(28, 59000, 2950, 56050, '2026-06', '2026-06-30', 'Paid'),
(29, 48000, 2400, 45600, '2026-06', '2026-06-30', 'Pending'),
(30, 72000, 3600, 68400, '2026-06', '2026-06-30', 'Paid'),
(31, 50000, 2500, 47500, '2026-06', '2026-06-30', 'Paid'),
(32, 52000, 2600, 49400, '2026-06', '2026-06-30', 'Pending'),
(33, 58000, 2900, 55100, '2026-06', '2026-06-30', 'Paid'),
(34, 49000, 2450, 46550, '2026-06', '2026-06-30', 'Paid'),
(35, 62000, 3100, 58900, '2026-06', '2026-06-30', 'Pending');
select * from payroll;

-- =======================================================
-- 8.RECRUITMENT TABLE 
-- =======================================================
CREATE TABLE recruitment (
		recruitment_id INT PRIMARY KEY,
		job_title VARCHAR(100),
		no_of_vacancies INT,
		qualification_required VARCHAR(20),
		experience_required VARCHAR(20),
		job_location VARCHAR(50),
		salary_range DECIMAL,
		posted_date DATE,
		last_date_to_apply DATE,
		status VARCHAR(20)
        );
INSERT INTO recruitment 
(recruitment_id, job_title, no_of_vacancies, qualification_required, experience_required, job_location, salary_range, posted_date, last_date_to_apply, status)
VALUES
(1, 'Software Engineer', 5, 'B.E/B.Tech', '0-2 years', 'Chennai', 60000, '2026-06-01', '2026-06-20', 'Open'),
(2, 'HR Executive', 2, 'MBA HR', '1-3 years', 'Chennai', 40000, '2026-06-02', '2026-06-18', 'Open'),
(3, 'Data Analyst', 3, 'B.Sc CS', '0-2 years', 'Bangalore', 55000, '2026-06-03', '2026-06-25', 'Open'),
(4, 'UI Developer', 4, 'B.E IT', '1-4 years', 'Chennai', 65000, '2026-06-04', '2026-06-22', 'Open'),
(5, 'Backend Developer', 3, 'B.E CSE', '2-5 years', 'Hyderabad', 70000, '2026-06-05', '2026-06-30', 'Open'),
(6, 'Tester', 6, 'B.Sc IT', '0-3 years', 'Chennai', 35000, '2026-06-06', '2026-06-28', 'Closed'),
(7, 'DevOps Engineer', 2, 'B.E CSE', '2-5 years', 'Bangalore', 80000, '2026-06-07', '2026-07-01', 'Open'),
(8, 'Project Manager', 1, 'MBA', '5+ years', 'Chennai', 120000, '2026-06-08', '2026-06-25', 'On Hold'),
(9, 'Support Engineer', 5, 'Diploma', '0-2 years', 'Coimbatore', 30000, '2026-06-09', '2026-06-20', 'Open'),
(10, 'Full Stack Developer', 3, 'B.E IT/CSE', '2-4 years', 'Chennai', 90000, '2026-06-10', '2026-07-05', 'Open'),
(11, 'Database Administrator', 2, 'B.E CSE/IT', '2-5 years', 'Bangalore', 75000, '2026-06-11', '2026-07-05', 'Open'),
(12, 'Network Engineer', 3, 'B.E ECE/CSE', '1-4 years', 'Chennai', 65000, '2026-06-12', '2026-07-02', 'Open'),
(13, 'Business Analyst', 2, 'MBA/B.E', '2-5 years', 'Hyderabad', 85000, '2026-06-13', '2026-07-10', 'Open'),
(14, 'Digital Marketing Executive', 4, 'MBA Marketing', '0-3 years', 'Coimbatore', 45000, '2026-06-14', '2026-07-05', 'Open'),
(15, 'Content Writer', 2, 'Any Degree', '0-2 years', 'Chennai', 35000, '2026-06-15', '2026-06-30', 'Closed'),
(16, 'Cloud Engineer', 3, 'B.E CSE/IT', '2-6 years', 'Bangalore', 95000, '2026-06-16', '2026-07-15', 'Open'),
(17, 'Cyber Security Analyst', 2, 'B.E CSE', '2-5 years', 'Hyderabad', 90000, '2026-06-17', '2026-07-12', 'Open'),
(18, 'Technical Recruiter', 2, 'MBA HR', '1-4 years', 'Chennai', 50000, '2026-06-18', '2026-07-08', 'Open'),
(19, 'Mobile App Developer', 3, 'B.E IT/CSE', '1-4 years', 'Bangalore', 85000, '2026-06-19', '2026-07-15', 'Open'),
(20, 'System Administrator', 2, 'B.Sc/B.E', '2-5 years', 'Coimbatore', 60000, '2026-06-20', '2026-07-10', 'Open'),
(21, 'Finance Analyst', 2, 'B.Com/M.Com/MBA', '1-3 years', 'Chennai', 55000, '2026-06-21', '2026-07-05', 'Open'),
(22, 'Accountant', 3, 'B.Com', '0-3 years', 'Madurai', 40000, '2026-06-22', '2026-07-12', 'Open'),
(23, 'Sales Executive', 5, 'Any Degree', '0-2 years', 'Salem', 35000, '2026-06-23', '2026-07-08', 'Open'),
(24, 'Marketing Manager', 1, 'MBA Marketing', '5+ years', 'Chennai', 100000, '2026-06-24', '2026-07-15', 'On Hold'),
(25, 'Team Lead', 2, 'B.E/B.Tech', '4-7 years', 'Bangalore', 110000, '2026-06-25', '2026-07-20', 'Open'),
(26, 'AI Engineer', 2, 'B.E CSE/AI', '2-5 years', 'Hyderabad', 120000, '2026-06-26', '2026-07-25', 'Open'),
(27, 'Machine Learning Engineer', 2, 'B.E/M.Tech', '2-5 years', 'Bangalore', 115000, '2026-06-27', '2026-07-25', 'Open'),
(28, 'Data Engineer', 3, 'B.E CSE', '1-4 years', 'Chennai', 85000, '2026-06-28', '2026-07-20', 'Open'),
(29, 'Product Manager', 1, 'MBA', '5+ years', 'Hyderabad', 130000, '2026-06-29', '2026-07-30', 'On Hold'),
(30, 'Technical Support Executive', 4, 'Diploma/Any Degree', '0-2 years', 'Coimbatore', 32000, '2026-06-30', '2026-07-15', 'Open');
select * from recruitment;
        
-- =======================================================
-- 9.CANDIDATE TABLE
-- =======================================================
CREATE TABLE candidate (
       candidate_id INT PRIMARY KEY AUTO_INCREMENT,
	   cand_name VARCHAR(50),
       cand_email VARCHAR(50),
       phone_no VARCHAR(15),
       gender VARCHAR(10),
       qualification VARCHAR(20),
       skills VARCHAR(150),
	   experience VARCHAR(20),
       recruitment_id INT, FOREIGN KEY (recruitment_id) REFERENCES recruitment(recruitment_id),
       apply_date DATE,
       resume_link VARCHAR(150),
       status VARCHAR(20)
       );
       
INSERT INTO candidate 
(cand_name, cand_email, phone_no, gender, qualification, skills, experience, recruitment_id, apply_date, resume_link, status)
VALUES
('Aarav', 'aarav@gmail.com', '9876500101', 'Male', 'B.E CSE', 'Java,SQL', '1 year', 1, '2026-06-01', 'resume1.pdf', 'Applied'),
('Diya', 'diya@gmail.com', '9876500102', 'Female', 'B.Tech IT', 'Python,SQL', '2 years', 2, '2026-06-02', 'resume2.pdf', 'Shortlisted'),
('Rohan', 'rohan@gmail.com', '9876500103', 'Male', 'B.Sc CS', 'HTML,CSS', '0 year', 3, '2026-06-03', 'resume3.pdf', 'Rejected'),
('Ishita', 'ishita@gmail.com', '9876500104', 'Female', 'MBA HR', 'HR,Communication', '1 year', 4, '2026-06-04', 'resume4.pdf', 'Applied'),
('Aditya', 'aditya@gmail.com', '9876500105', 'Male', 'B.E IT', 'Java,Spring', '3 years', 5, '2026-06-05', 'resume5.pdf', 'Selected'),
('Meera', 'meera1@gmail.com', '9876500106', 'Female', 'B.Sc IT', 'Python,SQL', '2 years', 1, '2026-06-06', 'resume6.pdf', 'Applied'),
('Karan', 'karan@gmail.com', '9876500107', 'Male', 'B.Tech', 'C++,Java', '4 years', 2, '2026-06-07', 'resume7.pdf', 'Shortlisted'),
('Sneha', 'sneha@gmail.com', '9876500108', 'Female', 'MCA', 'Java,SQL', '2 years', 3, '2026-06-08', 'resume8.pdf', 'Applied'),
('Vikram', 'vikram1@gmail.com', '9876500109', 'Male', 'B.E CSE', 'React,Node', '3 years', 4, '2026-06-09', 'resume9.pdf', 'Selected'),
('Ananya', 'ananya@gmail.com', '9876500110', 'Female', 'B.Sc CS', 'HTML,CSS,JS', '1 year', 5, '2026-06-10', 'resume10.pdf', 'Rejected'),
('Arjun', 'arjun1@gmail.com', '9876500111', 'Male', 'B.E IT', 'Java,SQL', '2 years', 1, '2026-06-11', 'resume11.pdf', 'Applied'),
('Kavya', 'kavya1@gmail.com', '9876500112', 'Female', 'MBA', 'HR,Excel', '1 year', 2, '2026-06-12', 'resume12.pdf', 'Shortlisted'),
('Manish', 'manish@gmail.com', '9876500113', 'Male', 'B.Sc CS', 'Python', '0 year', 3, '2026-06-13', 'resume13.pdf', 'Applied'),
('Harsha', 'harsha@gmail.com', '9876500114', 'Male', 'B.E CSE', 'Java,Spring', '3 years', 4, '2026-06-14', 'resume14.pdf', 'Selected'),
('Nandini', 'nandini@gmail.com', '9876500115', 'Female', 'B.Tech IT', 'C++,SQL', '2 years', 5, '2026-06-15', 'resume15.pdf', 'Rejected'),
('Yash', 'yash@gmail.com', '9876500116', 'Male', 'B.Sc IT', 'HTML,CSS', '1 year', 1, '2026-06-16', 'resume16.pdf', 'Applied'),
('Trisha', 'trisha@gmail.com', '9876500117', 'Female', 'MCA', 'Java,Python', '4 years', 2, '2026-06-17', 'resume17.pdf', 'Selected'),
('Dev', 'dev@gmail.com', '9876500118', 'Male', 'B.E IT', 'SQL,Java', '2 years', 3, '2026-06-18', 'resume18.pdf', 'Shortlisted'),
('Aishwarya', 'aishwarya@gmail.com', '9876500119', 'Female', 'B.Sc CS', 'C,Python', '1 year', 4, '2026-06-19', 'resume19.pdf', 'Applied'),
('Siddharth', 'siddharth@gmail.com', '9876500120', 'Male', 'MBA', 'HR,Management', '3 years', 5, '2026-06-20', 'resume20.pdf', 'Selected'),
('Naveen', 'naveen@gmail.com', '9876500121', 'Male', 'B.E CSE', 'Java,SQL', '2 years', 1, '2026-06-21', 'resume21.pdf', 'Applied'),
('Lakshmi', 'lakshmi1@gmail.com', '9876500122', 'Female', 'B.Tech', 'Python,AI', '1 year', 2, '2026-06-22', 'resume22.pdf', 'Rejected'),
('Pranav', 'pranav@gmail.com', '9876500123', 'Male', 'B.Sc IT', 'HTML,JS', '0 year', 3, '2026-06-23', 'resume23.pdf', 'Applied'),
('Swathi', 'swathi@gmail.com', '9876500124', 'Female', 'B.E IT', 'Java,Spring', '3 years', 4, '2026-06-24', 'resume24.pdf', 'Selected'),
('Raj', 'raj@gmail.com', '9876500125', 'Male', 'MCA', 'SQL,Java', '2 years', 5, '2026-06-25', 'resume25.pdf', 'Shortlisted'),
('Divya', 'divya1@gmail.com', '9876500126', 'Female', 'B.Sc CS', 'Python,SQL', '1 year', 1, '2026-06-26', 'resume26.pdf', 'Applied'),
('Sathish', 'sathish@gmail.com', '9876500127', 'Male', 'B.E CSE', 'React,Node', '4 years', 2, '2026-06-27', 'resume27.pdf', 'Selected'),
('Keerthi', 'keerthi1@gmail.com', '9876500128', 'Female', 'MBA', 'HR,Excel', '2 years', 3, '2026-06-28', 'resume28.pdf', 'Rejected'),
('Snehal', 'snehal@gmail.com', '9876500140', 'Female', 'B.Sc CS', 'Python,AI', '1 year', 5, '2026-07-10', 'resume40.pdf', 'Selected');
select * from candidate;

-- =======================================================
-- 10.INTERVIEW TABLE
-- =======================================================
CREATE TABLE interview (
    interview_id INT PRIMARY KEY AUTO_INCREMENT,
    candidate_id INT,FOREIGN KEY (candidate_id) REFERENCES candidate(candidate_id),
    recruitment_id INT, FOREIGN KEY (recruitment_id) REFERENCES recruitment(recruitment_id),
    interview_date DATE,
    interview_time TIME,
    interview_mode VARCHAR(20),
    round_no INT,
    status VARCHAR(20),
    feedback VARCHAR(100)
);
INSERT INTO interview
(candidate_id, recruitment_id, interview_date, interview_time,interview_mode, round_no, status, feedback)
VALUES
(1, 1, '2026-06-09', '10:00:00', 'Online', 1, 'Scheduled', 'Good communication'),
(2, 2, '2026-06-09', '11:00:00', 'Offline', 1, 'Scheduled', 'Awaiting evaluation'),
(3, 3, '2026-06-10', '10:30:00', 'Online', 1, 'Scheduled', 'Technical round pending'),
(4, 4, '2026-06-10', '02:00:00', 'Offline', 2, 'Completed', 'Excellent skills'),
(5, 5, '2026-06-11', '09:30:00', 'Online', 1, 'Completed', 'Good knowledge'),
(6, 1, '2026-06-11', '11:00:00', 'Online', 1, 'Scheduled', 'First round scheduled'),
(7, 2, '2026-06-12', '10:00:00', 'Offline', 2, 'Rejected', 'Poor answers'),
(8, 3, '2026-06-12', '01:00:00', 'Online', 1, 'Selected', 'Strong candidate'),
(9, 4, '2026-06-13', '10:45:00', 'Offline', 1, 'Completed', 'Good effort'),
(10, 5, '2026-06-13', '03:00:00', 'Online', 1, 'Scheduled', 'Waiting'),
(11, 1, '2026-06-16', '10:00:00', 'Online', 2, 'Completed', 'Good logic'),
(12, 2, '2026-06-16', '11:30:00', 'Offline', 1, 'Rejected', 'Not confident'),
(13, 3, '2026-06-17', '12:00:00', 'Online', 1, 'Selected', 'Excellent coding'),
(14, 4, '2026-06-17', '02:30:00', 'Offline', 2, 'Completed', 'Average'),
(15, 5, '2026-06-18', '09:45:00', 'Online', 1, 'Scheduled', 'Waiting'),
(16, 1, '2026-06-18', '02:30:00', 'Online', 1, 'Selected', 'Very good'),
(17, 2, '2026-06-19', '11:20:00', 'Offline', 2, 'Rejected', 'Weak answers'),
(18, 3, '2026-06-19', '01:10:00', 'Online', 1, 'Completed', 'Good try'),
(19, 4, '2026-06-20', '10:50:00', 'Offline', 1, 'Selected', 'Strong skills'),
(20, 5, '2026-06-20', '03:15:00', 'Online', 1, 'Scheduled', 'Waiting'),
(21, 1, '2026-06-21', '10:00:00', 'Online', 1, 'Scheduled', 'Technical round planned'),
(22, 2, '2026-06-21', '11:00:00', 'Offline', 1, 'Completed', 'Good understanding'),
(23, 3, '2026-06-22', '10:30:00', 'Online', 2, 'Selected', 'Excellent performance'),
(24, 4, '2026-06-22', '02:00:00', 'Offline', 1, 'Rejected', 'Insufficient experience'),
(25, 5, '2026-06-23', '09:30:00', 'Online', 1, 'Completed', 'Average technical skills'),
(26, 1, '2026-06-23', '11:00:00', 'Online', 1, 'Selected', 'Strong communication'),
(27, 2, '2026-06-24', '10:00:00', 'Offline', 2, 'Completed', 'Good analytical skills'),
(28, 3, '2026-06-24', '01:00:00', 'Online', 1, 'Scheduled', 'Waiting for interview');
select * from interview;

-- =======================================================
-- 11.TRAINING TABLE
-- =======================================================
CREATE TABLE training (
    training_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    training_title VARCHAR(100),
    training_type VARCHAR(50),
    trainer_name VARCHAR(50),
    start_date DATE,
    end_date DATE,
    mode VARCHAR(20),
    status VARCHAR(20),
    completion_percent INT,
    feedback VARCHAR(100),
    certification VARCHAR(50),
    FOREIGN KEY (emp_id) REFERENCES employee(emp_id)
);

INSERT INTO training
(emp_id, training_title, training_type, trainer_name, start_date, end_date, mode, status, completion_percent, feedback, certification)
VALUES

(1, 'Java Full Stack', 'Technical', 'Arun Kumar', '2026-06-01', '2026-06-10', 'Online', 'Completed', 100, 'Excellent performance', 'Yes'),
(2, 'HR Basics', 'Soft Skill', 'Meena', '2026-06-02', '2026-06-08', 'Offline', 'Completed', 100, 'Good participation', 'Yes'),
(3, 'SQL Mastery', 'Technical', 'Ravi', '2026-06-03', '2026-06-12', 'Online', 'Ongoing', 70, 'Good progress', 'No'),
(4, 'Communication Skills', 'Soft Skill', 'Anitha', '2026-06-04', '2026-06-09', 'Offline', 'Completed', 100, 'Average improvement', 'Yes'),
(5, 'React JS', 'Technical', 'Suresh', '2026-06-05', '2026-06-15', 'Online', 'Ongoing', 60, 'Needs improvement', 'No'),
(6, 'Python Basics', 'Technical', 'Karthik', '2026-06-06', '2026-06-14', 'Online', 'Completed', 100, 'Very good', 'Yes'),
(7, 'Leadership Training', 'Management', 'Divya', '2026-06-07', '2026-06-13', 'Offline', 'Completed', 100, 'Strong leadership', 'Yes'),
(8, 'Excel Advanced', 'Technical', 'Manoj', '2026-06-08', '2026-06-16', 'Online', 'Ongoing', 75, 'Good progress', 'No'),
(9, 'Time Management', 'Soft Skill', 'Priya', '2026-06-09', '2026-06-12', 'Offline', 'Completed', 100, 'Excellent', 'Yes'),
(10, 'Node JS', 'Technical', 'Vikram', '2026-06-10', '2026-06-20', 'Online', 'Ongoing', 50, 'Slow progress', 'No'),
(11, 'Spring Boot', 'Technical', 'Rajesh', '2026-06-11', '2026-06-20', 'Online', 'Completed', 100, 'Excellent understanding', 'Yes'),
(12, 'Recruitment Process', 'HR', 'Nivetha', '2026-06-12', '2026-06-18', 'Offline', 'Completed', 100, 'Good performance', 'Yes'),
(13, 'Power BI', 'Technical', 'Saravanan', '2026-06-13', '2026-06-22', 'Online', 'Ongoing', 80, 'Good analytical skills', 'No'),
(14, 'Public Speaking', 'Soft Skill', 'Harini', '2026-06-14', '2026-06-19', 'Offline', 'Completed', 100, 'Confident speaker', 'Yes'),
(15, 'Angular Development', 'Technical', 'Kumaravel', '2026-06-15', '2026-06-25', 'Online', 'Ongoing', 65, 'Learning well', 'No'),
(16, 'Cyber Security Fundamentals', 'Technical', 'Prakash', '2026-06-16', '2026-06-24', 'Online', 'Completed', 100, 'Excellent', 'Yes'),
(17, 'Project Management', 'Management', 'Deepika', '2026-06-17', '2026-06-23', 'Offline', 'Completed', 100, 'Leadership shown', 'Yes'),
(18, 'Advanced Excel', 'Technical', 'Ramesh', '2026-06-18', '2026-06-26', 'Online', 'Ongoing', 75, 'Good progress', 'No'),
(19, 'Conflict Resolution', 'Soft Skill', 'Keerthana', '2026-06-19', '2026-06-22', 'Offline', 'Completed', 100, 'Handled scenarios well', 'Yes'),
(20, 'MongoDB', 'Technical', 'Arvind', '2026-06-20', '2026-06-30', 'Online', 'Ongoing', 55, 'Needs more practice', 'No'),
(21, 'Data Structures', 'Technical', 'Vignesh', '2026-06-21', '2026-06-30', 'Online', 'Completed', 100, 'Excellent coding skills', 'Yes'),
(22, 'Payroll Management', 'HR', 'Janani', '2026-06-22', '2026-06-28', 'Offline', 'Completed', 100, 'Good understanding', 'Yes'),
(23, 'Tableau', 'Technical', 'Raghavan', '2026-06-23', '2026-07-02', 'Online', 'Ongoing', 70, 'Doing well', 'No'),
(24, 'Business Communication', 'Soft Skill', 'Gayathri', '2026-06-24', '2026-06-29', 'Offline', 'Completed', 100, 'Excellent communication', 'Yes'),
(25, 'AWS Cloud Basics', 'Technical', 'Sathish', '2026-06-25', '2026-07-05', 'Online', 'Ongoing', 60, 'Learning steadily', 'No'),
(26, 'Ethical Hacking', 'Technical', 'Balaji', '2026-06-26', '2026-07-04', 'Online', 'Completed', 100, 'Outstanding', 'Yes'),
(27, 'Team Building', 'Management', 'Monika', '2026-06-27', '2026-07-01', 'Offline', 'Completed', 100, 'Great teamwork', 'Yes'),
(28, 'MS Excel Expert', 'Technical', 'Shalini', '2026-06-28', '2026-07-06', 'Online', 'Ongoing', 85, 'Excellent progress', 'No'),
(29, 'Customer Service', 'Soft Skill', 'Rekha', '2026-06-29', '2026-07-03', 'Offline', 'Completed', 100, 'Very interactive', 'Yes'),
(30, 'Microservices Architecture', 'Technical', 'Naveen', '2026-06-30', '2026-07-10', 'Online', 'Ongoing', 50, 'Needs guidance', 'No');
select * from training;

-- =======================================================
-- 12.PROJECT TABLE
-- =======================================================
CREATE TABLE project (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(100),
    client_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(20),
    budget DECIMAL(10,2),
    project_manager VARCHAR(50),
    priority VARCHAR(20)
);

INSERT INTO project
(project_name, client_name, start_date, end_date, project_status, budget, project_manager, priority)
VALUES

('HR Payroll System', 'Infosys', '2026-06-01', '2026-09-01', 'Running', 500000, 'Ramya', 'High'),
('E-Commerce App', 'TCS', '2026-05-15', '2026-10-15', 'Running', 1200000, 'Suresh', 'High'),
('Banking System', 'HCL', '2026-04-10', '2026-08-30', 'Running', 900000, 'Kavin', 'High'),
('Inventory System', 'Wipro', '2026-06-05', '2026-08-20', 'Planned', 300000, 'Divya', 'Medium'),
('College ERP', 'Zoho', '2026-05-01', '2026-07-30', 'Completed', 700000, 'Arjun', 'High'),
('AI Chatbot System', 'Google', '2026-06-10', '2026-12-10', 'Running', 1500000, 'Rahul', 'High'),
('Hospital Management System', 'Apollo', '2026-05-20', '2026-11-20', 'Running', 800000, 'Meera', 'High'),
('Logistics Tracking App', 'Flipkart', '2026-06-01', '2026-09-15', 'Running', 650000, 'Vikram', 'Medium'),
('Food Delivery App', 'Swiggy', '2026-04-15', '2026-08-15', 'Completed', 1100000, 'Sneha', 'High'),
('CRM System', 'Salesforce', '2026-05-10', '2026-10-10', 'Running', 2000000, 'Arjun', 'High'),
('Employee Attendance System', 'Tech Mahindra', '2026-06-12', '2026-09-30', 'Running', 450000, 'Naveen', 'Medium'),
('Online Examination Portal', 'Cognizant', '2026-06-15', '2026-11-15', 'Running', 850000, 'Karthik', 'High'),
('Library Management System', 'Capgemini', '2026-05-20', '2026-08-20', 'Completed', 250000, 'Harini', 'Low'),
('Travel Booking Platform', 'MakeMyTrip', '2026-06-18', '2026-12-18', 'Running', 1400000, 'Praveen', 'High'),
('Insurance Claim Portal', 'ICICI Lombard', '2026-06-20', '2026-10-20', 'Running', 950000, 'Gayathri', 'Medium'),
('Learning Management System', 'Byju''s', '2026-05-25', '2026-09-25', 'Running', 600000, 'Keerthana', 'Medium'),
('Retail Billing Software', 'Reliance Retail', '2026-06-22', '2026-08-31', 'Planned', 350000, 'Ashwin', 'Low'),
('Vehicle Tracking System', 'Ashok Leyland', '2026-06-25', '2026-11-25', 'Running', 750000, 'Monika', 'High'),
('Hotel Reservation System', 'OYO', '2026-06-28', '2026-10-28', 'Running', 550000, 'Janani', 'Medium'),
('Online Voting System', 'Government Project', '2026-07-01', '2026-12-31', 'Planned', 1800000, 'Vignesh', 'High'),
('Smart Agriculture Platform', 'Mahindra Agri', '2026-07-05', '2027-01-05', 'Running', 1250000, 'Bharath', 'High'),
('Courier Management System', 'DTDC', '2026-07-08', '2026-11-08', 'Running', 500000, 'Lavanya', 'Medium'),
('Real Estate Management System', 'Brigade Group', '2026-07-10', '2026-12-10', 'Planned', 900000, 'Yogesh', 'Medium'),
('Job Portal Application', 'Naukri', '2026-07-12', '2026-11-30', 'Running', 700000, 'Aarthi', 'High'),
('Online Pharmacy System', 'NetMeds', '2026-07-15', '2027-01-15', 'Running', 1350000, 'Dinesh', 'High'),
('School Management System', 'DAV Schools', '2026-07-18', '2026-10-18', 'Completed', 400000, 'Nandhini', 'Medium'),
('Digital Banking Platform', 'SBI', '2026-07-20', '2027-03-20', 'Running', 2500000, 'Surya', 'High'),
('Event Management System', 'BookMyShow', '2026-07-22', '2026-11-22', 'Running', 650000, 'Rekha', 'Medium'),
('Asset Tracking System', 'L&T', '2026-07-25', '2026-12-25', 'Planned', 800000, 'Akshaya', 'Low'),
('Healthcare Analytics Dashboard', 'Fortis', '2026-07-28', '2027-01-28', 'Running', 1600000, 'Madhan', 'High');
select * from project;

-- =======================================================
-- 13.EMPLOYEE PROJECT TABLE
-- =======================================================
CREATE TABLE employee_project (
    emp_project_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT, FOREIGN KEY (emp_id) REFERENCES employee(emp_id),
    project_id INT, FOREIGN KEY (project_id) REFERENCES project(project_id),
    role VARCHAR(50),
    assigned_date DATE,
    allocation_percent INT,
    status VARCHAR(20)
);
INSERT INTO employee_project
(emp_id, project_id, role, assigned_date, allocation_percent, status)
VALUES
(1, 1, 'Project Manager', '2026-06-01', 100, 'Active'),
(2, 1, 'Backend Developer', '2026-06-02', 80, 'Active'),
(6, 1, 'Frontend Developer', '2026-05-16', 80, 'Active'),
(7, 2, 'Tester', '2026-05-17', 70, 'Active'),
(8, 2, 'Project Manager', '2026-04-10', 100, 'Active'),
(9, 2, 'Backend Developer', '2026-04-11', 90, 'Active'),
(10, 3, 'Security Engineer', '2026-04-11', 80, 'Active'),
(11, 3, 'Project Manager', '2026-06-05', 100, 'Active'),
(17, 3, 'Project Manager', '2026-06-10', 100, 'Active'),
(18, 4, 'AI Engineer', '2026-06-11', 90, 'Active'),
(19, 4, 'Backend Developer', '2026-06-11', 80, 'Active'),
(2, 4, 'Tester', '2026-05-21', 60, 'Active'),
(3, 5, 'Project Manager', '2026-06-01', 100, 'Active'),
(6, 5, 'Project Manager', '2026-04-15', 100, 'Completed'),
(7, 5, 'Developer', '2026-04-16', 80, 'Completed'),
(8, 6, 'Tester', '2026-04-16', 70, 'Completed'),
(11, 6, 'Tester', '2026-05-11', 70, 'Active'),
(12, 6, 'Project Manager', '2026-06-12', 100, 'Planned'),
(13, 7, 'Developer', '2026-06-13', 60, 'Planned'),
(14, 7, 'Project Manager', '2026-05-05', 100, 'Active'),
(15, 7, 'Full Stack Developer', '2026-05-06', 90, 'Active'),
(16, 8, 'Tester', '2026-05-06', 70, 'Active'),
(17, 8, 'Project Manager', '2026-06-03', 100, 'Completed'),
(18, 8, 'Developer', '2026-06-04', 80, 'Completed'),
(19, 9, 'Project Manager', '2026-06-01', 100, 'Active'),
(20, 9, 'Security Engineer', '2026-06-02', 90, 'Active'),
(1, 9, 'Project Manager', '2026-05-25', 100, 'Active'),
(2, 10, 'Data Analyst', '2026-05-26', 80, 'Active'),
(3, 10, 'Developer', '2026-05-26', 70, 'Active'),
(21, 11, 'Project Manager', '2026-06-12', 100, 'Active'),
(22, 11, 'Backend Developer', '2026-06-12', 80, 'Active'),
(23, 11, 'Tester', '2026-06-13', 70, 'Active'),
(24, 12, 'Project Manager', '2026-06-15', 100, 'Active'),
(25, 12, 'Network Engineer', '2026-06-15', 90, 'Active'),
(26, 12, 'System Administrator', '2026-06-16', 80, 'Active'),
(27, 13, 'Business Analyst', '2026-06-18', 100, 'Active'),
(28, 13, 'Project Manager', '2026-06-18', 100, 'Active'),
(29, 13, 'Developer', '2026-06-19', 75, 'Active'),
(30, 14, 'Digital Marketing Executive', '2026-06-20', 90, 'Active'),
(31, 14, 'Content Writer', '2026-06-20', 80, 'Active'),
(32, 14, 'Project Manager', '2026-06-21', 100, 'Active'),
(33, 15, 'Content Writer', '2026-06-22', 80, 'Completed'),
(34, 15, 'Project Manager', '2026-06-22', 100, 'Completed'),
(35, 16, 'Cloud Engineer', '2026-06-23', 90, 'Active'),
(36, 16, 'DevOps Engineer', '2026-06-23', 85, 'Active'),
(37, 16, 'Project Manager', '2026-06-24', 100, 'Active'),
(38, 17, 'Cyber Security Analyst', '2026-06-25', 90, 'Active'),
(39, 17, 'Security Engineer', '2026-06-25', 80, 'Active'),
(40, 17, 'Project Manager', '2026-06-26', 100, 'Active'),
(41, 18, 'HR Executive', '2026-06-27', 80, 'Active'),
(42, 18, 'Recruitment Specialist', '2026-06-27', 90, 'Active'),
(43, 18, 'Project Manager', '2026-06-28', 100, 'Active'),
(44, 19, 'Mobile App Developer', '2026-06-29', 90, 'Active'),
(45, 19, 'UI Developer', '2026-06-29', 80, 'Active'),
(46, 19, 'Project Manager', '2026-06-30', 100, 'Active'),
(47, 20, 'System Administrator', '2026-07-01', 85, 'Active'),
(48, 20, 'Support Engineer', '2026-07-01', 80, 'Active'),
(49, 20, 'Project Manager', '2026-07-02', 100, 'Active'),
(50, 21, 'Finance Analyst', '2026-07-03', 90, 'Active'),
(51, 21, 'Project Manager', '2026-07-03', 100, 'Active');
select * from employee_project;

-- =======================================================
-- 14.PERFORMANCE TABLE
-- =======================================================
CREATE TABLE performance_review (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT, FOREIGN KEY (emp_id) REFERENCES employee(emp_id),
    review_period VARCHAR(20),
    review_date DATE,
    technical_score DECIMAL(3,1),
    communication_score DECIMAL(3,1),
    teamwork_score DECIMAL(3,1),
    overall_score DECIMAL(3,1),
    rating VARCHAR(20),
    manager_comments VARCHAR(200),
    status VARCHAR(20)
);
INSERT INTO performance_review 
(emp_id, review_period, review_date, technical_score, communication_score, teamwork_score, overall_score, rating, manager_comments, status)
VALUES
(1, '2026-Q2', '2026-06-30', 9.0, 8.5, 9.0, 8.8, 'Good', 'Strong leadership in projects', 'Completed'),
(2, '2026-Q2', '2026-06-30', 8.2, 8.0, 8.5, 8.2, 'Good', 'Handles tasks efficiently', 'Completed'),
(3, '2026-Q2', '2026-06-30', 9.3, 8.9, 9.1, 9.1, 'Excellent', 'Excellent technical expertise', 'Completed'),
(4, '2026-Q2', '2026-06-30', 7.8, 7.5, 7.9, 7.7, 'Good', 'Good team collaboration', 'Completed'),
(5, '2026-Q2', '2026-06-30', 8.0, 7.5, 8.0, 7.8, 'Good', 'Good teamwork', 'Completed'),
(6, '2026-Q2', '2026-06-30', 8.7, 8.3, 8.6, 8.5, 'Good', 'Strong performer', 'Completed'),
(7, '2026-Q2', '2026-06-30', 4.5, 5.0, 4.8, 4.8, 'Poor', 'Weak technical skills', 'Improvement Needed'),
(8, '2026-Q2', '2026-06-30', 6.8, 7.0, 7.2, 7.0, 'Average', 'Can improve productivity', 'Completed'),
(9, '2026-Q2', '2026-06-30', 8.0, 7.8, 8.1, 8.0, 'Good', 'Meets expectations consistently', 'Completed'),
(10, '2026-Q2', '2026-06-30', 7.0, 7.2, 7.5, 7.2, 'Good', 'Steady performance', 'Completed'),
(11, '2026-Q2', '2026-06-30', 9.5, 9.0, 9.2, 9.2, 'Excellent', 'Outstanding contribution', 'Completed'),
(12, '2026-Q2', '2026-06-30', 7.0, 7.2, 7.1, 7.1, 'Good', 'Dependable employee', 'Completed'),
(13, '2026-Q2', '2026-06-30', 9.0, 9.0, 9.0, 9.0, 'Excellent', 'Top performer', 'Completed'),
(14, '2026-Q2', '2026-06-30', 5.8, 6.2, 6.0, 6.0, 'Average', 'Needs skill enhancement', 'Completed'),
(15, '2026-Q2', '2026-06-30', 8.9, 8.5, 8.8, 8.7, 'Excellent', 'Great project delivery', 'Completed'),
(16, '2026-Q2', '2026-06-30', 5.5, 6.0, 5.8, 5.7, 'Average', 'Needs communication improvement', 'Completed'),
(17, '2026-Q2', '2026-06-30', 6.0, 6.5, 6.0, 6.2, 'Average', 'Needs improvement in coding speed', 'Completed'),
(18, '2026-Q2', '2026-06-30', 7.6, 7.8, 7.9, 7.8, 'Good', 'Positive attitude', 'Completed'),
(19, '2026-Q2', '2026-06-30', 8.4, 8.2, 8.5, 8.4, 'Good', 'Reliable and dedicated', 'Completed'),
(20, '2026-Q2', '2026-06-30', 6.5, 6.8, 6.9, 6.7, 'Average', 'Requires mentoring', 'Completed'),
(21, '2026-Q2', '2026-06-30', 9.1, 8.8, 9.0, 9.0, 'Excellent', 'Exceptional work quality', 'Completed'),
(22, '2026-Q2', '2026-06-30', 7.5, 7.0, 7.8, 7.4, 'Good', 'Consistent performance', 'Completed'),
(23, '2026-Q2', '2026-06-30', 7.9, 8.0, 7.8, 7.9, 'Good', 'Consistent performer', 'Completed'),
(24, '2026-Q2', '2026-06-30', 9.2, 8.8, 9.0, 9.0, 'Excellent', 'Outstanding developer', 'Completed'),
(25, '2026-Q2', '2026-06-30', 5.0, 5.5, 5.2, 5.2, 'Poor', 'Needs significant improvement', 'Improvement Needed'),
(26, '2026-Q2', '2026-06-30', 8.8, 8.6, 8.7, 8.7, 'Excellent', 'High-quality work', 'Completed'),
(27, '2026-Q2', '2026-06-30', 7.4, 7.5, 7.6, 7.5, 'Good', 'Good communication skills', 'Completed'),
(28, '2026-Q2', '2026-06-30', 8.5, 8.0, 8.2, 8.2, 'Good', 'Reliable employee', 'Completed'),
(29, '2026-Q2', '2026-06-30', 8.1, 8.0, 8.2, 8.1, 'Good', 'Strong team player', 'Completed'),
(30, '2026-Q2', '2026-06-30', 9.4, 9.1, 9.3, 9.3, 'Excellent', 'Outstanding overall performance', 'Completed'),
(31, '2026-Q2', '2026-06-30', 8.1, 8.0, 8.2, 8.1, 'Good', 'Maintains quality work', 'Completed'),
(32, '2026-Q2', '2026-06-30', 7.3, 7.5, 7.4, 7.4, 'Good', 'Positive attitude towards work', 'Completed'),
(33, '2026-Q2', '2026-06-30', 8.6, 8.4, 8.5, 8.5, 'Good', 'Strong technical knowledge', 'Completed'),
(34, '2026-Q2', '2026-06-30', 6.8, 7.0, 6.9, 6.9, 'Average', 'Can improve consistency', 'Completed'),
(35, '2026-Q2', '2026-06-30', 9.0, 8.8, 9.1, 9.0, 'Excellent', 'Excellent leadership skills', 'Completed'),
(36, '2026-Q2', '2026-06-30', 7.8, 7.6, 7.7, 7.7, 'Good', 'Dependable team member', 'Completed'),
(37, '2026-Q2', '2026-06-30', 8.9, 8.7, 8.8, 8.8, 'Good', 'Performs beyond expectations', 'Completed'),
(38, '2026-Q2', '2026-06-30', 5.9, 6.1, 6.0, 6.0, 'Average', 'Needs additional training', 'Completed'),
(39, '2026-Q2', '2026-06-30', 8.4, 8.2, 8.3, 8.3, 'Good', 'Strong contributor', 'Completed'),
(40, '2026-Q2', '2026-06-30', 9.3, 9.0, 9.2, 9.2, 'Excellent', 'Outstanding project ownership', 'Completed');
select* from performance_review ;


-- =======================================================
-- 15. ASSET MANAGEMENT TABLE
-- =======================================================
CREATE TABLE asset (
    asset_id INT PRIMARY KEY AUTO_INCREMENT,
    asset_name VARCHAR(100),
    asset_type VARCHAR(50),
    purchase_date DATE,
    warranty_end DATE,
    asset_status VARCHAR(20),
    assigned_to VARCHAR(50),
    location VARCHAR(50)
);
INSERT INTO asset
(asset_name, asset_type, purchase_date, warranty_end, asset_status, assigned_to, location)
VALUES

('Dell Inspiron 15 Laptop', 'Laptop', '2025-01-10', '2028-01-10', 'Assigned', 'Ramya', 'Chennai Office'),
('HP Pavilion Laptop', 'Laptop', '2025-02-15', '2028-02-15', 'Assigned', 'Suresh', 'Chennai Office'),
('Lenovo ThinkPad X1', 'Laptop', '2025-03-20', '2028-03-20', 'Available', NULL, 'Mumbai Office'),
('Apple MacBook Air M2', 'Laptop', '2025-04-05', '2028-04-05', 'Assigned', 'Kavin', 'Bangalore Office'),
('iPhone 14', 'Mobile', '2025-04-01', '2027-04-01', 'Assigned', 'Divya', 'Chennai Office'),
('Samsung Galaxy S23', 'Mobile', '2025-05-10', '2027-05-10', 'Available', NULL, 'Bangalore Office'),
('Dell 24-inch Monitor', 'Monitor', '2024-11-05', '2027-11-05', 'Assigned', 'Arjun', 'Chennai Office'),
('HP 22-inch Monitor', 'Monitor', '2024-12-10', '2027-12-10', 'Available', NULL, 'Mumbai Office'),
('Lenovo Legion Laptop', 'Laptop', '2025-06-01', '2028-06-01', 'Assigned', 'Harini', 'Chennai Office'),
('Acer Aspire 7', 'Laptop', '2025-06-15', '2028-06-15', 'Available', NULL, 'Bangalore Office'),
('MacBook Pro M3', 'Laptop', '2025-07-01', '2028-07-01', 'Assigned', 'Rahul', 'Mumbai Office'),
('Samsung Galaxy S24', 'Mobile', '2025-07-10', '2027-07-10', 'Assigned', 'Janani', 'Chennai Office'),
('OnePlus 12', 'Mobile', '2025-07-15', '2027-07-15', 'Available', NULL, 'Bangalore Office'),
('iPhone 15', 'Mobile', '2025-08-01', '2027-08-01', 'Assigned', 'Vignesh', 'Mumbai Office'),
('LG 27-inch Monitor', 'Monitor', '2025-01-20', '2028-01-20', 'Assigned', 'Gayathri', 'Chennai Office'),
('Samsung 24-inch Monitor', 'Monitor', '2025-02-05', '2028-02-05', 'Available', NULL, 'Bangalore Office'),
('Canon Laser Printer', 'Printer', '2025-03-01', '2028-03-01', 'Assigned', 'Admin Team', 'Chennai Office'),
('HP Color Printer', 'Printer', '2025-03-15', '2028-03-15', 'Available', NULL, 'Mumbai Office'),
('Cisco Router 2900', 'Network Device', '2025-04-01', '2030-04-01', 'Assigned', 'IT Department', 'Chennai Office'),
('D-Link 24 Port Switch', 'Network Device', '2025-04-10', '2030-04-10', 'Assigned', 'IT Department', 'Bangalore Office'),
('Logitech Wireless Keyboard', 'Peripheral', '2025-05-01', '2027-05-01', 'Assigned', 'Karthik', 'Chennai Office'),
('Logitech Wireless Mouse', 'Peripheral', '2025-05-01', '2027-05-01', 'Assigned', 'Deepika', 'Chennai Office'),
('Dell Docking Station', 'Accessory', '2025-05-20', '2028-05-20', 'Available', NULL, 'Mumbai Office'),
('Epson Projector', 'Projector', '2025-06-01', '2029-06-01', 'Assigned', 'Training Room', 'Chennai Office'),
('BenQ Projector', 'Projector', '2025-06-10', '2029-06-10', 'Available', NULL, 'Bangalore Office'),
('Microsoft Surface Laptop', 'Laptop', '2025-08-15', '2028-08-15', 'Assigned', 'Monika', 'Chennai Office'),
('Asus ZenBook', 'Laptop', '2025-09-01', '2028-09-01', 'Assigned', 'Praveen', 'Mumbai Office'),
('Apple iPad Air', 'Tablet', '2025-09-15', '2028-09-15', 'Available', NULL, 'Bangalore Office');
select * from asset;


-- ======================================================
-- SAMPLE QUERIES
-- ======================================================
select * from employee;
select emp_name , email, salary from employee;
select * from employee where salary > 50000;
select * from employee where gender = "female";
select * from employee where join_date > '2025-01-01';
select * from employee order by salary  desc;
select * from employee order by emp_name asc ;
select distinct  emp_id  from employee;
select * from employee where emp_name like 'R%' ;
select * from candidate where cand_name like '%a' ;
select * from employee where salary between 40000 and 60000;
select * from project where start_date >'2026-06-01' AND start_date  < '2026-08-01';
select * from employee where dept_id in (1,2,3);
select * from employee where dept_id !=5;
select * from payroll order by basic_salary desc limit 1;
select * from payroll order by basic_salary asc limit 1;
select avg(basic_salary) from payroll;
select sum(basic_salary) from payroll;
select count(emp_id) from employee;
select dept_id from employee group by dept_id;
SELECT d.dept_name, COUNT(e.emp_id) AS employee_count FROM department d LEFT JOIN employee e ON d.dept_id = e.dept_id GROUP BY d.dept_id, d.dept_name;
SELECT ds.desig_name, COUNT(e.emp_id) AS employee_count FROM designation ds LEFT JOIN employee e ON ds.desig_id = e.desig_id GROUP BY ds.desig_id, ds.desig_name;
SELECT d.dept_name, AVG(e.salary) AS average_salary FROM department d JOIN employee e ON d.dept_id = e.dept_id GROUP BY d.dept_id, d.dept_name;
SELECT e.emp_name, d.dept_name FROM employee e INNER JOIN department d ON e.dept_id = d.dept_id;
SELECT e.emp_name, ds.desig_name FROM employee e INNER JOIN designation ds ON e.desig_id = ds.desig_id;
SELECT e.emp_name, p.* FROM employee e INNER JOIN payroll p ON e.emp_id = p.emp_id;
SELECT e.emp_name, l.leave_type, l.leave_status FROM employee e LEFT JOIN leave_table l ON e.emp_id = l.emp_id;
SELECT p.project_name, e.emp_name FROM employee_project ep RIGHT JOIN project p ON ep.project_id = p.project_id LEFT JOIN employee e ON ep.emp_id = e.emp_id;
SELECT e.emp_name, d.dept_name, ds.desig_name FROM employee e JOIN department d ON e.dept_id = d.dept_id JOIN designation ds ON e.desig_id = ds.desig_id;
SELECT emp_name, salary FROM employee WHERE salary > (SELECT AVG(salary)FROM employee);
SELECT * FROM employee WHERE dept_id = (SELECT dept_id FROM employee GROUP BY dept_id ORDER BY COUNT(*) DESC LIMIT 1 );
SELECT emp_name, dept_id, salary FROM employee e1 WHERE salary = ( SELECT MAX(salary) FROM employee e2 WHERE e1.dept_id = e2.dept_id );
SELECT dept_name FROM department d WHERE EXISTS ( SELECT 1 FROM employee e WHERE d.dept_id = e.dept_id );
SELECT emp_name, salary, CASE WHEN salary >= 60000 THEN 'High' WHEN salary >= 50000 THEN 'Medium' ELSE 'Low' END AS Salary_Category FROM employee;
SELECT UPPER(emp_name) AS Employee_Name FROM employee;
SELECT emp_name, LENGTH(emp_name) AS Name_Length FROM employee;
SELECT emp_name, LEFT(emp_name,3) AS First_Three_Chars FROM employee;
SELECT * FROM employee WHERE YEAR(join_date)=YEAR(CURDATE());
CREATE VIEW employee_department_view AS SELECT e.emp_id, e.emp_name, d.dept_name FROM employee e JOIN department d ON e.dept_id = d.dept_id;
CREATE VIEW payroll_view AS SELECT e.emp_name, p.net_salary, p.payment_status FROM employee e JOIN payroll p ON e.emp_id = p.emp_id; 
CREATE INDEX idx_emp_name ON employee(emp_name);
DELIMITER $$

CREATE PROCEDURE GetEmployeesByDepartment(IN dept INT)
BEGIN
    SELECT *
    FROM employee
    WHERE dept_id = dept;
END $$

DELIMITER ;
CREATE TABLE employee_log(
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    action_date DATETIME
);

DELIMITER $$

CREATE TRIGGER trg_employee_insert
AFTER INSERT ON employee
FOR EACH ROW
BEGIN
    INSERT INTO employee_log(emp_id, action_date)
    VALUES(NEW.emp_id, NOW());
END $$

DELIMITER ;
SELECT * FROM ( SELECT emp_name, salary, DENSE_RANK() OVER(ORDER BY salary DESC) AS rnk FROM employee ) t WHERE rnk <= 3; 


