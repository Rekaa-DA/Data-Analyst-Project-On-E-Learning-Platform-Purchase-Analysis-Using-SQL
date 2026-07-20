# 🎓 Online E-Learning Platform Sales Analysis using MySQL

## 📊 Project Overview

This project focuses on analyzing purchase data from an online e-learning platform using MySQL.

The main objective was to design a relational database and use SQL queries to analyze learner behavior, course popularity, sales performance and revenue trends.

The database was designed with three interconnected tables:

* `learners`
* `courses`
* `purchases`

SQL concepts such as `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, `GROUP BY`, `HAVING`, `ORDER BY`, aggregate functions and revenue calculations were used to perform business-oriented data analysis.

The analysis helped identify top-performing courses, high-value learners, category-wise revenue performance and courses with low or no demand.

---

## 🚀 Tech Stack

<p>
  <img src="https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white"/>
  <img src="https://img.shields.io/badge/SQL-336791"/>
  <img src="https://img.shields.io/badge/Database%20Design-025E8C"/>
</p>

---

## ⚡ SQL Concepts Used

* Database and table creation
* Primary Keys and Foreign Keys
* Relational Database Design
* `INNER JOIN`
* `LEFT JOIN`
* `RIGHT JOIN`
* `GROUP BY`
* `HAVING`
* `ORDER BY`
* Aggregate Functions
* `SUM()`
* `COUNT()`
* `MAX()`
* Revenue Calculations
* Data Filtering
* Multi-table Analysis

---

## 🗄️ Database and Schema

A MySQL database named `Online_platform` was created for this project.

The database consists of three relational tables:

### 👤 `learners` Table

Stores learner-related information.

| Column       | Description     |
| ------------ | --------------- |
| `learner_id` | Primary Key     |
| `full_name`  | Learner name    |
| `country`    | Learner country |

---

### 📚 `courses` Table

Stores information about the available courses.

| Column        | Description     |
| ------------- | --------------- |
| `course_id`   | Primary Key     |
| `course_name` | Course name     |
| `category`    | Course category |
| `unit_price`  | Course price    |

Course categories include:

* SQL
* Python
* Excel
* Power BI

---

### 🛒 `purchases` Table

Stores learner transaction details.

| Column          | Description                 |
| --------------- | --------------------------- |
| `purchase_id`   | Primary Key                 |
| `learner_id`    | Foreign Key                 |
| `course_id`     | Foreign Key                 |
| `quantity`      | Number of courses purchased |
| `purchase_date` | Purchase date               |

The `learner_id` and `course_id` fields were connected using foreign key relationships to maintain data consistency and relational integrity.

---

## 📦 Sample Data

The database was populated with:

* 👥 8 learners
* 📚 11 courses
* 🛒 Multiple purchase records
* 🌍 Learners from different countries
* 📊 Courses across multiple categories

The dataset was designed to support learner behavior analysis, course performance analysis and revenue analysis.

---

## 🎯 Project Objectives

1. Analyze learner purchase behavior
2. Identify top-selling courses
3. Evaluate category-wise revenue performance
4. Identify high-value learners
5. Analyze learner spending patterns
6. Identify courses with low or no demand
7. Compare course popularity across categories
8. Practice SQL joins and relational database analysis
9. Generate business insights from transactional data
10. Provide recommendations to improve course sales and learner engagement

---

## 📊 Key Business Insights

1. 🏆 Priya generated the highest revenue and total spending with **₹10,500** through Power BI course purchases.

2. 💰 The **Power BI category generated the highest revenue of ₹15,500** among all course categories.

3. 📚 **Power BI, Python Basics and Advanced SQL** were the top-selling courses based on total quantity sold.

4. 📈 SQL, Python, Excel and Power BI courses showed strong learner participation and consistent purchases.

5. 🎯 Ravi, Meena and Arun purchased courses from multiple categories, indicating diversified learning interests.

6. ⚠️ MySQL Database Management, Python Automation and Excel Dashboarding had no purchase records.

7. 🔗 `INNER JOIN`, `LEFT JOIN` and `RIGHT JOIN` queries helped combine learner, course and purchase data effectively.

8. 💵 Revenue analysis helped identify top-performing categories and learner spending behavior.

9. 📊 The analysis successfully identified both high-performing and low-performing courses within the e-learning platform.

---

## 🧠 Key Insights

* Power BI was the highest-revenue course category.
* A small number of courses contributed significantly to total sales.
* Learners showed interest in multiple technical skill categories.
* Some courses had no purchase records and require improved marketing.
* Learner purchase behavior can support personalized course recommendations.
* SQL joins enabled effective analysis across multiple relational tables.
* Revenue analysis provided insights into learner spending and course performance.

---

## 📈 Analytics Approach

### 🔍 Descriptive Analysis

Analyzed learner purchases, course sales and category-wise revenue.

### 🧪 Diagnostic Analysis

Identified the reasons behind high and low course performance by comparing purchase quantity, revenue and category performance.

### 🎯 Business Analysis

Evaluated learner spending behavior and identified high-value learners and popular learning categories.

### 💡 Prescriptive Recommendations

Recommended targeted marketing, course bundles, discounts and personalized course recommendations to improve platform growth.

---

## 💡 Business Recommendations

1. Focus marketing efforts on high-performing categories such as **Power BI, SQL and Python**.

2. Introduce bundled course offers to encourage learners to purchase courses from multiple categories.

3. Improve promotional strategies for low-performing courses using discounts and targeted advertising.

4. Use learner purchase behavior to provide personalized course recommendations.

5. Regularly analyze learner trends and course performance to improve business growth and learner engagement.

---

## 🛠️ Tools Used

* MySQL
* SQL
* Relational Database Design
* SQL Joins
* Aggregate Functions
* Revenue Analysis
* Business Analysis

---

## 📌 Conclusion

This project demonstrated how MySQL and SQL queries can be used to analyze learner purchase patterns, course popularity and revenue trends within an online e-learning platform.

By designing a relational database and applying SQL joins, aggregations and business analysis techniques, the project successfully identified top-performing courses, high-value learners, high-revenue categories and courses with low demand.

The insights generated from this analysis can support data-driven decisions related to marketing strategy, course management, personalized recommendations and learner engagement.

---

## 👤 Author

**Rekaa**

📊 Aspiring Data Analyst
🚀 Open to Data Analyst Jobs, Internships and Collaborations
