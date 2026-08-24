# Advanced SQL Practice — MySQL

A structured SQL practice repository focused on advanced and commonly used MySQL concepts for Data Analyst interview preparation.

## 📌 Topics Covered

* Views
* Stored Procedures
* Triggers
* Recursive CTEs
* Temporary Tables
* UNION
* UNION ALL
* PIVOT & UNPIVOT
* Indexes
* Transactions

  * START TRANSACTION
  * COMMIT
  * ROLLBACK
  * SAVEPOINT
  * ROLLBACK TO SAVEPOINT

## 🗄️ Database

**Database:** MySQL 8.0+

## 📂 Repository Structure

```text
Advanced-SQL-Practice/
│
├── data/
│   └── Employees_Dataset.sql
│
├── practice/
│   └── Advanced_SQL_Practice.sql
│
└── README.md
```

## 📊 Dataset

The practice dataset contains employee-related information such as:

* Employee ID
* Employee Name
* Department
* Salary
* Manager ID
* City
* Joining Date

An additional `ExEmployees` table is used to practice `UNION` and `UNION ALL`.

A `Salary_Audit` table is also used to practice SQL triggers and transaction concepts.

## 🧠 Practice Areas

### Views

Created views for:

* HR employees
* High-salary employees
* Employee information without salary

### Stored Procedures

Practiced:

* Procedures without parameters
* Procedures with input parameters
* Updating employee salaries through procedures

### Triggers

Practiced:

* `AFTER UPDATE` triggers
* `BEFORE INSERT` triggers
* `OLD` and `NEW` values
* Custom errors using `SIGNAL SQLSTATE`
* Salary audit logging

### Recursive CTEs

Practiced:

* Number generation
* Date generation
* Employee hierarchy using `ManagerID`

### Temporary Tables

Practiced creating temporary tables for filtered employee data.

### UNION & UNION ALL

Practiced:

* Combining result sets
* Removing duplicates with `UNION`
* Keeping duplicates with `UNION ALL`

### PIVOT & UNPIVOT

Since MySQL does not provide native `PIVOT` and `UNPIVOT` operators, equivalent techniques were practiced using conditional aggregation and `UNION ALL`.

### Indexes

Practiced:

* Creating indexes
* Checking indexes
* Dropping indexes

### Transactions

Practiced:

* `START TRANSACTION`
* `COMMIT`
* `ROLLBACK`
* `SAVEPOINT`
* `ROLLBACK TO SAVEPOINT`

## 🎯 Objective

The purpose of this repository is to strengthen practical SQL skills and build a solid understanding of advanced MySQL concepts through hands-on practice.

This repository is part of my ongoing Data Analyst SQL learning and interview preparation.

## 🛠️ Tools Used

* MySQL
* MySQL Workbench
* GitHub

## 📈 Learning Outcome

Through this practice, I worked on SQL concepts beyond basic querying and explored how SQL can be used for:

* Data retrieval
* Data transformation
* Automation
* Auditing
* Hierarchical data
* Performance optimization
* Data integrity
* Transaction management

---

**Author:** Adarsh Kumar
