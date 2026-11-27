# 📊 Project 1 – Data Digger

<div align="center">

### 🗄️ A SQL-Based Database Management and Data Analysis Project

**Create • Insert • Update • Delete • Retrieve • Analyze**

![SQL](https://img.shields.io/badge/SQL-Database-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-Compatible-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Project](https://img.shields.io/badge/Project-1-orange?style=for-the-badge)

</div>

---

## ✨ Overview

**Data Digger** is a beginner-friendly SQL project that demonstrates how to create and manage a relational database using SQL queries.

The project creates a database named `Data_digger` and works with four related tables: `customers`, `orders`, `products`, and `orderdetails`. It includes sample records and queries for inserting, viewing, updating, deleting, filtering, sorting, and summarizing data.

The SQL commands are provided in `data_digger.sql`. The `Output` folder contains screenshots of the project execution.

## 🎯 Project Objectives

- Create a database and relational tables.
- Define primary keys and foreign key relationships.
- Insert sample records into tables.
- Retrieve records using `SELECT`.
- Update existing records using `UPDATE`.
- Delete records using `DELETE`.
- Filter and sort records using `WHERE` and `ORDER BY`.
- Perform calculations using aggregate functions.
- Group records and find top results.

## 🚀 Features

| No. | Feature | Description |
|:---:|---|---|
| 1 | Database Creation | Creates and selects the `Data_digger` database |
| 2 | Table Creation | Creates Customers, Orders, Products, and OrderDetails tables |
| 3 | Primary Keys | Defines unique identifiers for each table |
| 4 | Foreign Keys | Connects orders to customers and order details to orders and products |
| 5 | Insert Records | Adds sample customer, order, product, and order-detail records |
| 6 | Retrieve Data | Displays all records or selected records |
| 7 | Update Data | Changes customer addresses, order amounts, and product prices |
| 8 | Delete Data | Removes records based on specified conditions |
| 9 | Filtering | Filters records using `WHERE` and `BETWEEN` |
| 10 | Sorting | Sorts product prices using `ORDER BY` |
| 11 | Aggregate Functions | Uses `MAX()`, `MIN()`, `AVG()`, `SUM()`, and `COUNT()` |
| 12 | Grouping | Uses `GROUP BY` to calculate product-wise quantities |
| 13 | Top Results | Uses `ORDER BY` and `LIMIT` to display the top three quantities |

## 🧱 Database Tables

The project contains four relational tables.

### 1. Customers

Stores customer information.

| Column | Data Type | Description |
|---|---|---|
| `customer_id` | INT | Primary key |
| `name` | VARCHAR(30) | Customer name |
| `email` | VARCHAR(30) | Customer email |
| `address` | VARCHAR(30) | Customer address |

### 2. Orders

Stores customer order information.

| Column | Data Type | Description |
|---|---|---|
| `order_id` | INT | Primary key |
| `customer_id` | INT | Foreign key referencing Customers |
| `order_date` | DATE | Date of order |
| `total_amount` | DECIMAL(10,2) | Total order amount |

### 3. Products

Stores product information.

| Column | Data Type | Description |
|---|---|---|
| `product_id` | INT | Primary key |
| `product_name` | VARCHAR(30) | Product name |
| `price` | DECIMAL(10,3) | Product price |
| `stock` | INT | Available stock |

### 4. OrderDetails

Stores the products included in orders.

| Column | Data Type | Description |
|---|---|---|
| `orderdetail_id` | INT | Primary key |
| `order_id` | INT | Foreign key referencing Orders |
| `product_id` | INT | Foreign key referencing Products |
| `quantity` | INT | Product quantity |
| `subtotal` | DECIMAL(10,2) | Subtotal amount |

## 🔗 Table Relationships

```text
Customers
   |
   | customer_id
   |
   └──────── Orders
                 |
                 | order_id
                 |
                 └──────── OrderDetails
                                |
                                | product_id
                                |
                             Products
```

- One customer can have multiple orders.
- One order can have multiple order-detail records.
- Each order-detail record refers to a product.

## 🧠 SQL Concepts Used

| SQL Concept | Usage in Project |
|---|---|
| `CREATE DATABASE` | Creates the database |
| `USE` | Selects the database |
| `CREATE TABLE` | Creates database tables |
| `PRIMARY KEY` | Identifies each record uniquely |
| `FOREIGN KEY` | Creates relationships between tables |
| `INSERT INTO` | Adds records |
| `SELECT` | Retrieves records |
| `WHERE` | Filters records using a condition |
| `UPDATE` | Modifies existing records |
| `DELETE` | Deletes records |
| `ORDER BY` | Sorts query results |
| `BETWEEN` | Filters values within a range |
| `MAX()` / `MIN()` | Finds maximum and minimum values |
| `AVG()` | Calculates an average |
| `SUM()` | Calculates a total |
| `COUNT()` | Counts records |
| `GROUP BY` | Groups records for calculations |
| `LIMIT` | Restricts the number of returned rows |

## 📂 Project Structure

```text
Project-1 Data Digger/
│
├── data_digger.sql
├── README.md
│
└── Output/
    ├── Output-1.png
    ├── Output-2.png
    ├── Output-3.png
    ├── Output-4.png
    ├── Output-5.png
    ├── Output-6.png
    ├── Output-7.png
    └── Output-8.png
```

## 📸 Output Screenshots

The following screenshots are included in the `Output` folder.

<div align="center">

### 🖥️ Output 1
<img src="Output/Output-1.png" alt="Data Digger Output 1" width="90%">

### 🖥️ Output 2
<img src="Output/Output-2.png" alt="Data Digger Output 2" width="90%">

### 🖥️ Output 3
<img src="Output/Output-3.png" alt="Data Digger Output 3" width="90%">

### 🖥️ Output 4
<img src="Output/Output-4.png" alt="Data Digger Output 4" width="90%">

### 🖥️ Output 5
<img src="Output/Output-5.png" alt="Data Digger Output 5" width="90%">

### 🖥️ Output 6
<img src="Output/Output-6.png" alt="Data Digger Output 6" width="90%">

### 🖥️ Output 7
<img src="Output/Output-7.png" alt="Data Digger Output 7" width="90%">

### 🖥️ Output 8
<img src="Output/Output-8.png" alt="Data Digger Output 8" width="90%">

</div>

## 🎬 Project Demonstration

Watch the complete project demonstration:

[▶️ Click Here to Watch Data Digger Project](https://github.com/Aditi020802/SQL-Projects-/blob/main/Project-1%20Data%20Digger/Project%20Demonstration.mov)

## ⚙️ How to Run the Project

1. Download and extract the ZIP file.
2. Open MySQL Workbench or another MySQL-compatible SQL editor.
3. Open the `data_digger.sql` file.
4. Connect to your MySQL server.
5. Execute the SQL script.
6. Run the `SELECT` statements to view the table records and query results.

> **Note:** The script creates the database and tables, then inserts sample data. If you run the complete script again, existing database/table names may cause errors unless you reset or remove the existing database first.

## 📦 Requirements

- MySQL Server
- MySQL Workbench or another SQL editor
- Basic knowledge of SQL

## 🎓 Learning Outcomes

By completing this project, the learner practices:

- Creating and managing a relational database.
- Designing tables with primary and foreign keys.
- Understanding relationships between tables.
- Performing CRUD operations (Create, Read, Update, Delete).
- Writing conditions to filter records.
- Sorting and limiting query results.
- Using aggregate functions for basic data analysis.
- Grouping records to calculate summaries.

## 🚧 Possible Future Improvements

- Add SQL `JOIN` queries to display related data from multiple tables.
- Add subqueries for more advanced data retrieval.
- Add stock availability and order-total reports.
- Add constraints such as `NOT NULL` and `CHECK`.
- Add more sample records and test cases.

## 📊 Project Snapshot

| Category | Details |
|---|---|
| Project | Data Digger |
| Project Number | 1 |
| Language | SQL |
| Database | MySQL |
| Database Name | `Data_digger` |
| Tables | 4 |
| SQL File | `data_digger.sql` |
| Output Screenshots | 8 |
| Project Type | Relational Database Management |

## 👤 Developer

<div align="center">

### **Aditi Modhvadiya**

**SQL • MySQL • Database Management • Data Analysis**

Built for learning and practice.

</div>

---

<div align="center">

### ⭐ Project 1 – Data Digger

**Create → Manage → Retrieve → Analyze**

[⬆ Back to Top](#-project-1--data-digger)

</div>
