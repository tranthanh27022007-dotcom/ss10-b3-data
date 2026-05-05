create database if not exists Departments;
use Departments;

CREATE TABLE Departments (
Dept_ID INT PRIMARY KEY,
Dept_Name VARCHAR(100)
);
CREATE TABLE Invoices (
Invoice_ID INT PRIMARY KEY,
Patient_ID INT,
Dept_ID INT,
Amount DECIMAL(10, 2)
);
INSERT INTO Departments VALUES (1, 'Nội' ), (2, 'Ngoại' );
INSERT INTO Invoices VALUES (101, 1, 1, 500.00), (102, 2, 1, 300.00), (103, 3, 2,1000.00);

CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name AS 'Tên Khoa',
    COUNT(i.Patient_ID) AS 'Tổng số bệnh nhân',
    SUM(i.Amount) AS 'Tổng doanh thu'
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

UPDATE Department_Revenue_View 
SET `Tổng doanh thu` = 2000 
WHERE `Tên Khoa` = 'Nội';