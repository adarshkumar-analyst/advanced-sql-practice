
  -- ================================
-- SQL Practice Set (Advanced Topics)
-- Topics:
-- Views
-- Stored Procedures
-- Triggers
-- Recursive CTE
-- Temporary Tables
-- UNION & UNION ALL
-- PIVOT & UNPIVOT
-- Index
-- Transactions
-- ================================

-- =====================
-- VIEWS
-- =====================

-- Q1. Create a View that displays only HR employees.
create view hr_employees as
select *
 from employees
  where Department='HR';
  
  select *
   from  hr_employees;

-- Q2. Create a View showing EmpName, Department and Salary where Salary > 30000.
create view high_salary_employees as 
select EmpName,
	   Department,
       Salary
 from employees
   where Salary>30000;
   
   select *
           from high_salary_employees;


-- Q3. Create a View that hides the Salary column but displays all other employee details.
create view Employee_public as 
select EmpID,
       EmpName,
       Department,
       City,
       JoiningDate
  from employees;
  
  select *
    from employee_public;
  

-- =====================
-- STORED PROCEDURES
-- =====================

-- Q4. Create a Stored Procedure to display all IT employees.

delimiter //

create procedure get_IT_employees() 

begin

select *
  from employees
    where Department="IT";
    
 end //
 
 delimiter ;
 
 call get_IT_employees();

-- Q5. Create a Stored Procedure that accepts Department as a parameter and returns employees of that department.

delimiter //

create procedure get_employee_by_department
( in dept_name varchar(30) 
)
 
begin 

select *
   from employees
     where Department=dept_name;
     
end //

delimiter ;

call  get_employee_by_department('HR');
call get_employee_by_department('IT');


-- Q6. Create a Stored Procedure that increases the salary of all HR employees by 10%.
SET SQL_SAFE_UPDATES = 0;

delimiter //

create procedure increased_hr_dept_salary ()

begin 

update employees
set salary=salary*1.10
where Department='HR';

select *
 from employees
  where Department='HR';

end //
delimiter ;

call increased_hr_dept_salary();

-- =====================
-- TRIGGERS
-- =====================

-- Q7. Create an AFTER UPDATE Trigger that stores Old Salary, New Salary and Updated Date in the Salary_Audit table whenever an employee's salary is updated.
CREATE TABLE Salary_Audit(
AuditID INT AUTO_INCREMENT PRIMARY KEY,
EmpID INT,
OldSalary INT,
NewSalary INT,
UpdatedDate DATETIME);

drop trigger if exists trg_salary_update;


delimiter //

create trigger trg_salary_update
after update
on employees
for each row

begin
      insert into salary_audit (
                  EmpID,
                  OldSalary,
                  NewSalary,
                  UpdatedDate
                  )
	values(
    Old.EmpID,
    old.Salary,
    New.Salary,
    now()
    );
    
end	//
delimiter ;
    
update employees
set salary=50000
where EmpID=101;
  
-- Q8. Create a BEFORE INSERT Trigger that prevents inserting an employee whose salary is less than 10000.

delimiter //
create trigger try_check_salary
before insert
on employees
for each row

begin 
  if new.salary<10000 then
  signal sqlstate '45000'
  set message_text='Salary must be at least 10000';
  end if;
  
  end //
  
  delimiter ;
  
insert into employees values(
111,'Ayush','IT',9000,null,'Delhi','2025-01-01');
  
-- =====================
-- RECURSIVE CTE
-- =====================

-- Q9. Generate numbers from 1 to 50 using a Recursive CTE.
with recursive num_cte as(
select 1 as num 

union all

select num + 1
 from num_cte
  where num<50)
  
select *
 from num_cte;

-- Q10. Generate dates from '2025-01-01' to '2025-01-15' using a Recursive CTE.

with recursive date_cte as (
select date('2025-01-01') as dt

union all

select date_add(dt,interval 1 day )
from date_cte 
 where dt<'2025-01-15'
)

select *
  from date_cte;


-- Q11. Display the Employee Hierarchy using ManagerID with a Recursive CTE.

with recursive hierarchy_cte as (
 select EmpID,
        EmpNAME,
        Department,
        ManagerID,
        1 as level
from employees
where ManagerID is null

union all 	

select e.EmpID,
       e.EmpName,
       e.Department,
       e.ManagerID,
       eh.level +1
from employees e 
join hierarchy_cte eh
on eh.EmpID=e.ManagerID )

select *
 from hierarchy_cte;
 


-- =====================
-- TEMPORARY TABLES
-- =====================

-- Q12. Create a Temporary Table containing employees earning more than 40000.
create temporary table high_salary as (
select *
  from employees
   where Salary>40000);

select *
  from high_salary;

-- Q13. Create another Temporary Table containing only HR employees and display its data.
create temporary table hr_emp_details as (
select *
 from employees
  where Department='HR');
  
select *
  from hr_emp_details;

-- =====================
-- UNION & UNION ALL
-- =====================

-- Create another table named ExEmployees and insert sample data.
create table ExEmployees  (
EmpID int primary key,
EmpName varchar(50),
Department varchar(50),
Salary int,
ManagerID int,
City varchar(50),
JoiningDate date
);

insert into ExEmployees values
(105,'Amit','IT',50000,102,'Mumbai','2021-09-10'),
(110,'Vikas','HR',51536,101,'Delhi','2021-12-05');

select *
 from exemployees;
-- Q14. Display employee names from Employees and ExEmployees using UNION.

select * from employees
 union 
select * from exemployees;

-- Q15. Display employee names from Employees and ExEmployees using UNION ALL.
select * from employees
 union all
select * from exemployees;


-- Q16. Insert duplicate employee names into ExEmployees and explain the difference between UNION and UNION ALL based on the output.

-- Note:
-- The ExEmployees table already contains duplicate employee records
-- (e.g., Amit and Vikas) for demonstration purposes.

-- UNION:
-- Returns only DISTINCT rows by removing duplicate records from the combined result set.

-- UNION ALL:
-- Returns ALL rows from both tables, including duplicate records.
-- It does not perform duplicate elimination, making it generally faster than UNION.

-- =====================
-- PIVOT & UNPIVOT
-- =====================

-- Q17. Pivot the Employees table so that Departments become columns and display the Total Salary of each department.

select "Total Salary" as 
     ' Departments
         &
	Salary' ,
sum(case when Department='HR' then Salary end) as HR,
sum(case when Department='IT' then Salary end) as IT,
sum(case when Department='Finance' then Salary end) as Finance,
sum(case when Department='Sales' then Salary end) as Sales
 from employees;


-- Q18. Convert the Pivoted table back into rows using UNPIVOT.
-- (If using MySQL, perform the equivalent using UNION ALL since MySQL doesn't support UNPIVOT directly.)

select 'HR' as Department,
        sum(salary) as total_salary
from employees
where Department='HR'

union all

select 'IT' as Department,
        sum(salary) as total_salary
from employees
where Department='IT'

union all 

select 'Finance' as Department,
        sum(salary) as total_salary
from employees
where Department='Finance'

union all

select 'Sales' as Department,
        sum(salary) as total_salary
from employees
where Department='Sales';


-- =====================
-- INDEX
-- =====================

-- Q19. Create an Index on the Department column.
-- Explain why indexing this column can improve query performance.

create index idx_departmet
on employees(Department);

show index
 from employees;
 
 drop index idx_departmet
 on employees;


-- =====================
-- TRANSACTIONS
-- =====================

-- Q20.
-- Write a transaction that:
-- 1. Begins a transaction.
-- 2. Updates an employee's salary.
-- 3. Inserts a record into Salary_Audit.
-- 4. Commits the transaction.
SET SQL_SAFE_UPDATES = 0;

start transaction;

update employees
set salary=60000
    where EmpID=101;
    
commit;


start transaction;
update employees
set salary=40000
where EmpID=102;

rollback;


-- Then write another example that:
-- 1. Begins a transaction.
-- 2. Updates an employee's salary.
-- 3. Rolls back the transaction.
start transaction;

update employees
set salary=40000
where EmpID=102;

rollback;

update employees
set salary=50000
where EmpID=102;

commit;

-- Finally, write an example using SAVEPOINT and ROLLBACK TO SAVEPOINT.

start transaction;

update employees
set salary=45000
where EmpID=106;

savepoint save_1;

update employees
set salary=45000
where EmpID=105;

rollback to save_1;

update employees
set salary=60000
where EmpID=105;

commit ;






