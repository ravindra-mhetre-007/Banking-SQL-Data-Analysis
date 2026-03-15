# 🏦 Banking SQL Data Analysis Project

## 📌 Project Overview

This project demonstrates a **Banking Database System built using SQL**.
It simulates real-world banking operations including customer management, bank branches, accounts, transactions, and loans.

The goal of this project is to practice **database design, data generation, and SQL data analysis** using a banking dataset.

---

## 🗄 Database Schema

The project includes the following tables:

* **customers** – Stores customer personal information
* **branches** – Stores bank branch details
* **accounts** – Stores account information and balances
* **transactions** – Records deposits and withdrawals
* **loans** – Stores customer loan details

### Table Relationships

customers → accounts
branches → accounts
accounts → transactions
customers → loans

---

## 📊 Dataset

Each table contains sample banking data used for analysis.

| Table        | Rows |
| ------------ | ---- |
| customers    | 70   |
| branches     | 70   |
| accounts     | 70   |
| transactions | 70   |
| loans        | 70   |

The dataset includes:

* Customer names and contact details
* Branch locations
* Account balances
* Transaction records
* Loan information

---

## 📂 Project Files

```
schema_setup.sql
data_generation.sql
bank_segmentations.sql
```

### 1️⃣ schema_setup.sql

Creates the **database and table structure** including primary and foreign keys.

### 2️⃣ data_generation.sql

Inserts **sample data into all tables**.

### 3️⃣ bank_segmentations.sql

Contains **SQL analysis queries** used to generate insights.

---

## 🔍 SQL Analysis Performed

The project includes queries such as:

* Customer segmentation based on account balance
* Top customers by account balance
* Branch-wise total balance
* Customers with and without loans
* Deposit vs withdrawal summary
* Loan segmentation
* Transaction analysis

---

## 📈 Window Functions Used

Advanced SQL analysis using:

* `RANK()`
* `ROW_NUMBER()`
* `DENSE_RANK()`
* `PERCENT_RANK()`
* `LAG()`
* `LEAD()`

These functions help perform ranking and analytical calculations.

---

## 🛠 Technologies Used

* SQL
* MySQL
* Relational Database Design

---

## 🎯 Project Objectives

* Practice SQL queries and database design
* Perform banking data analysis
* Implement customer segmentation
* Generate business insights from data

---

## 👨‍💻 Author

**Ravindra Mhetre**
SQL & Data Analysis Project
