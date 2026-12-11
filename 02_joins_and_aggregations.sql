-- MySQL joins, self-joins, and grouping solutions

-- 1. LeetCode 175 - Combine Two Tables
-- Tables: Person(personId, lastName, firstName), Address(addressId, personId, city, state)
SELECT p.firstName,
       p.lastName,
       a.city,
       a.state
FROM Person p
LEFT JOIN Address a
  ON p.personId = a.personId;

-- 2. LeetCode 181 - Employees Earning More Than Their Managers
-- Table: Employee(id, name, salary, managerId)
SELECT e.name AS Employee
FROM Employee e
JOIN Employee m
  ON e.managerId = m.id
WHERE e.salary > m.salary;

-- 3. LeetCode 182 - Duplicate Emails (Self-Join)
-- Table: Person(id, email)
SELECT DISTINCT p1.email AS Email
FROM Person p1
JOIN Person p2
  ON p1.email = p2.email
 AND p1.id <> p2.id;

-- 4. LeetCode 183 - Customers Who Never Order
-- Tables: Customers(id, name), Orders(id, customerId)
SELECT c.name AS Customers
FROM Customers c
LEFT JOIN Orders o
  ON c.id = o.customerId
WHERE o.id IS NULL;

-- 5. LeetCode 197 - Rising Temperature
-- Table: Weather(id, recordDate, temperature)
SELECT w1.id
FROM Weather w1
JOIN Weather w2
  ON DATEDIFF(w1.recordDate, w2.recordDate) = 1
WHERE w1.temperature > w2.temperature;

-- 6. LeetCode 570 - Managers with at Least 5 Direct Reports
-- Table: Employee(id, name, department, managerId)
SELECT m.name
FROM Employee m
JOIN Employee e
  ON m.id = e.managerId
GROUP BY m.id, m.name
HAVING COUNT(e.id) >= 5;

-- 7. LeetCode 1280 - Students and Examinations
-- Tables: Students(student_id, student_name), Subjects(subject_name), Examinations(student_id, subject_name)
SELECT s.student_id,
       s.student_name,
       sub.subject_name,
       COUNT(ex.subject_name) AS attended_exams
FROM Students s
CROSS JOIN Subjects sub
LEFT JOIN Examinations ex
  ON s.student_id = ex.student_id
 AND sub.subject_name = ex.subject_name
GROUP BY s.student_id, s.student_name, sub.subject_name
ORDER BY s.student_id, sub.subject_name;

-- 8. LeetCode 1934 - Confirmation Rate
-- Tables: Signups(user_id, time_stamp), Confirmations(user_id, time_stamp, action)
SELECT s.user_id,
       ROUND(AVG(CASE WHEN c.action = 'confirmed' THEN 1.0 ELSE 0.0 END), 2) AS confirmation_rate
FROM Signups s
LEFT JOIN Confirmations c
  ON s.user_id = c.user_id
GROUP BY s.user_id;

-- 9. LeetCode 1378 - Replace Employee ID With The Unique Identifier
-- Tables: Employees(id, name), EmployeeUNI(id, unique_id)
SELECT eu.unique_id,
       e.name
FROM Employees e
LEFT JOIN EmployeeUNI eu
  ON e.id = eu.id;

-- 10. LeetCode 1068 - Product Sales Analysis I
-- Tables: Sales(sale_id, product_id, year, quantity, price), Product(product_id, product_name)
SELECT p.product_name,
       s.year,
       s.price
FROM Sales s
JOIN Product p
  ON s.product_id = p.product_id;

-- 11. LeetCode 1581 - Customer Who Visited but Did Not Make Any Transactions
-- Tables: Visits(visit_id, customer_id), Transactions(transaction_id, visit_id, amount)
SELECT v.customer_id,
       COUNT(v.visit_id) AS count_no_trans
FROM Visits v
LEFT JOIN Transactions t
  ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;

-- 12. LeetCode 1661 - Average Time of Process per Machine
-- Table: Activity(machine_id, process_id, activity_type, timestamp)
SELECT a1.machine_id,
       ROUND(AVG(a2.timestamp - a1.timestamp), 3) AS processing_time
FROM Activity a1
JOIN Activity a2
  ON a1.machine_id = a2.machine_id
 AND a1.process_id = a2.process_id
 AND a1.activity_type = 'start'
 AND a2.activity_type = 'end'
GROUP BY a1.machine_id;

-- 13. LeetCode 577 - Employee Bonus
-- Tables: Employee(empId, name, supervisor, salary), Bonus(empId, bonus)
SELECT e.name,
       b.bonus
FROM Employee e
LEFT JOIN Bonus b
  ON e.empId = b.empId
WHERE b.bonus < 1000
   OR b.bonus IS NULL;

-- 14. LeetCode 1251 - Average Selling Price
-- Tables: Prices(product_id, start_date, end_date, price), UnitsSold(product_id, purchase_date, units)
SELECT p.product_id,
       ROUND(COALESCE(SUM(p.price * u.units) / SUM(u.units), 0), 2) AS average_price
FROM Prices p
LEFT JOIN UnitsSold u
  ON p.product_id = u.product_id
 AND u.purchase_date BETWEEN p.start_date AND p.end_date
GROUP BY p.product_id;

-- 15. LeetCode 1075 - Project Employees I
-- Tables: Project(project_id, employee_id), Employee(employee_id, name, experience_years)
SELECT p.project_id,
       ROUND(AVG(e.experience_years), 2) AS average_years
FROM Project p
JOIN Employee e
  ON p.employee_id = e.employee_id
GROUP BY p.project_id;

-- 16. LeetCode 1084 - Sales Analysis III
-- Tables: Product(product_id, product_name, unit_price), Sales(seller_id, product_id, buyer_id, sale_date, quantity, price)
SELECT p.product_id,
       p.product_name
FROM Product p
JOIN Sales s
  ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
HAVING MIN(s.sale_date) >= '2019-01-01'
   AND MAX(s.sale_date) <= '2019-03-31';

-- 17. LeetCode 607 - Sales Person
-- Tables: SalesPerson(sales_id, name, salary, commission_rate, hire_date), Company(com_id, name, city), Orders(order_id, order_date, com_id, sales_id, amount)
SELECT sp.name
FROM SalesPerson sp
WHERE sp.sales_id NOT IN (
    SELECT o.sales_id
    FROM Orders o
    JOIN Company c
      ON o.com_id = c.com_id
    WHERE c.name = 'RED'
);

-- 18. LeetCode 1731 - The Number of Employees Which Report to Each Employee
-- Table: Employees(employee_id, name, reports_to, age)
SELECT m.employee_id,
       m.name,
       COUNT(e.employee_id) AS reports_count,
       ROUND(AVG(e.age)) AS average_age
FROM Employees m
JOIN Employees e
  ON m.employee_id = e.reports_to
GROUP BY m.employee_id, m.name
ORDER BY m.employee_id ASC;

-- 19. LeetCode 1407 - Top Travellers
-- Tables: Users(id, name), Rides(id, user_id, distance)
SELECT u.name,
       COALESCE(SUM(r.distance), 0) AS travelled_distance
FROM Users u
LEFT JOIN Rides r
  ON u.id = r.user_id
GROUP BY u.id, u.name
ORDER BY travelled_distance DESC, u.name ASC;

-- 20. LeetCode 1327 - List the Products Ordered in a Period
-- Tables: Products(product_id, product_name, product_category), Orders(product_id, order_date, unit)
SELECT p.product_name,
       SUM(o.unit) AS unit
FROM Products p
JOIN Orders o
  ON p.product_id = o.product_id
WHERE o.order_date >= '2020-02-01'
  AND o.order_date < '2020-03-01'
GROUP BY p.product_id, p.product_name
HAVING SUM(o.unit) >= 100;
