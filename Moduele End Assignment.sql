============================================
ONLINE E-LEARNING PLATFORM SALES ANALYSIS
Database: Online_platform
============================================

CREATE Database Online_platform;
Use Online_platform;

CREATE Table learners(learner_id Int Auto_increment primary key,
full_name Varchar(30),
Country Varchar(30));

CREATE Table courses(course_id Int auto_increment Primary Key,
course_name Varchar(30),
category Varchar(30),
unit_price Decimal(10,2));

CREATE Table purchases(purchase_id Int auto_increment Primary Key,
Quantity Int,	
purchase_date Date,
course_id Int,
learner_id Int,	
Foreign key(Course_id) References Courses(Course_id),
Foreign key(learner_id) References learners(learner_id));

INSERT INTO learners (full_name, country)
VALUES
('Ravi', 'India'),
('Meena', 'India'),
('Arun', 'India'),
('Priya', 'India'),
('Karthik', 'India'),
('Divya', 'India'),
('Suresh', 'India'),
('Anitha', 'India');


INSERT INTO courses (course_name, category, unit_price)
VALUES
('SQL Basics', 'SQL', 2000.00),
('Advanced SQL', 'SQL', 3000.00),
('MySQL Database Management', 'SQL', 3200.00),
('Python Basics', 'Python', 2500.00),
('Python for Data Analysis', 'Python', 3500.00),
('Python Automation', 'Python', 4000.00),
('Excel Basics', 'Excel', 1500.00),
('Advanced Excel', 'Excel', 2500.00),
('Excel Dashboarding', 'Excel', 3000.00),
('Power BI', 'Power BI', 3500.00),
('DAX in Power BI', 'Power BI', 5000.00);

INSERT INTO purchases (quantity, purchase_date, course_id, learner_id)
VALUES
(1, '2026-05-01', 1, 1),
(2, '2026-05-02', 4, 2),
(1, '2026-05-03', 7, 3),
(3, '2026-05-04', 10, 4),
(2, '2026-05-05', 2, 5),
(1, '2026-05-06', 5, 6),
(2, '2026-05-07', 8, 7),
(1, '2026-05-08', 11, 8);

INSERT INTO purchases (quantity, purchase_date, course_id, learner_id)
VALUES
(1, '2026-05-09', 4, 1),
(2, '2026-05-10', 10, 1),
(1, '2026-05-11', 7, 2);

---- inner join --- 
SELECT 
l.full_name AS learner_name,
c.course_name AS course_name,
c.category AS category,
p.quantity AS quantity,
ROUND(c.unit_price * p.quantity, 2) AS total_amount,
p.purchase_date AS purchase_date
FROM learners l
INNER JOIN purchases p
ON l.learner_id = p.learner_id
INNER JOIN courses c
ON p.course_id = c.course_id
ORDER BY total_amount DESC;
---- leftjoin -----
SELECT 
l.learner_id,
l.full_name,
c.course_name,
c.category,
p.quantity,
p.purchase_date,
ROUND(c.unit_price * p.quantity, 2) AS total_amount
FROM learners l
LEFT JOIN purchases p
ON l.learner_id = p.learner_id
LEFT JOIN courses c
ON p.course_id = c.course_id
ORDER BY total_amount DESC;
----- right join ---- 
SELECT 
l.learner_id,
l.full_name,
c.course_name,
c.category,
p.quantity,
p.purchase_date,
ROUND(c.unit_price * p.quantity, 2) AS total_amount
FROM learners l
RIGHT JOIN purchases p
ON l.learner_id = p.learner_id
RIGHT JOIN courses c
ON p.course_id = c.course_id
ORDER BY total_amount DESC;

---- 1.Display each learner’s total spending ----

SELECT l.full_name,
l.country,
sum(p.quantity * c.unit_price) as Total_spent
from
learners as l
join
purchases as p
on l.learner_id = p.learner_id
join
courses as c
on p.course_id = c.course_id
group by 
l.full_name,
l.country;

-- 2.Find the top 3 most purchased courses based on total quantity sold. -- 

SELECT c.Course_name,
Sum(p.quantity) as Total_Quantity
from courses as c
Join Purchases as P
on c.course_id = p.course_id
group by c.course_name,c.course_id
Order by Total_Quantity desc
Limit 3;

------ 3.Each course category’s total revenue ------

SELECT c.category,                                  
sum(c.unit_price * p.Quantity) as Total_Revenue,
COUNT(DISTINCT p.learner_id) AS unique_learners
FROM
courses as c
Join
Purchases as p
on c.course_id = p.course_id
group by c.category;

------ 4. List all learners who have purchased courses from more than one category.

SELECT l.full_name,
count(DISTINCT c.category) as category_count,
l.learner_id
from learners as l
JOIN
purchases as p
on p.learner_id = l.learner_id
JOIN
courses as c 
on c.course_id = p.course_id
GROUP BY 
l.learner_id,
l.full_name
HAVING 
COUNT(DISTINCT c.category) > 1;

Select * from courses;
Select * from Purchases;
Select * from learners;

----5.Identify courses that have not been purchased at all.----

SELECT 
c.course_id,
c.course_name,
c.category,
c.unit_price
FROM courses AS c
LEFT JOIN purchases AS p
ON c.course_id = p.course_id
WHERE p.course_id IS NULL;




