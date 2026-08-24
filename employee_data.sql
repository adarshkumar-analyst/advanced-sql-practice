create database ad_practice;
use ad_practice;

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Department VARCHAR(30),
    Salary INT,
    ManagerID INT,
    City VARCHAR(30),
    JoiningDate DATE
);

INSERT INTO Employees VALUES
(101,'Adarsh','HR',25000,NULL,'Delhi','2024-01-10'),
(102,'Rahul','IT',45000,101,'Mumbai','2023-08-15'),
(103,'Neha','HR',30000,101,'Delhi','2024-02-20'),
(104,'Riya','Finance',35000,103,'Pune','2022-05-18'),
(105,'Amit','IT',50000,102,'Mumbai','2021-09-10'),
(106,'Karan','Sales',28000,104,'Delhi','2024-06-12'),
(107,'Simran','Finance',42000,103,'Pune','2020-11-08'),
(108,'Rohit','IT',39000,102,'Delhi','2023-03-15'),
(109,'Pooja','Sales',26000,104,'Jaipur','2022-10-30'),
(110,'Vikas','HR',32000,101,'Delhi','2021-12-05');