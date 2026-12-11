-- MySQL filtering and single-table select solutions

-- 1. LeetCode 1757 - Recyclable and Low Fat Products
-- Table: Products(product_id, low_fats, recyclable)
SELECT product_id
FROM Products
WHERE low_fats = 'Y'
  AND recyclable = 'Y';

-- 2. LeetCode 584 - Find Customer Referee
-- Table: Customer(id, name, referee_id)
SELECT name
FROM Customer
WHERE referee_id IS NULL
   OR referee_id <> 2;

-- 3. LeetCode 595 - Big Countries
-- Table: World(name, continent, area, population, gdp)
SELECT name, population, area
FROM World
WHERE area >= 3000000
   OR population >= 25000000;

-- 4. LeetCode 1148 - Article Views I
-- Table: Views(article_id, author_id, viewer_id, view_date)
SELECT DISTINCT author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY id ASC;

-- 5. LeetCode 1683 - Invalid Tweets
-- Table: Tweets(tweet_id, content)
SELECT tweet_id
FROM Tweets
WHERE CHAR_LENGTH(content) > 15;

-- 6. LeetCode 620 - Not Boring Movies
-- Table: Cinema(id, movie, description, rating)
SELECT id, movie, description, rating
FROM Cinema
WHERE id % 2 = 1
  AND description <> 'boring'
ORDER BY rating DESC;

-- 7. LeetCode 1873 - Calculate Special Bonus
-- Table: Employees(employee_id, name, salary)
SELECT employee_id,
       CASE
           WHEN employee_id % 2 = 1 AND name NOT LIKE 'M%' THEN salary
           ELSE 0
       END AS bonus
FROM Employees
ORDER BY employee_id ASC;

-- 8. LeetCode 1527 - Patients With a Condition
-- Table: Patients(patient_id, patient_name, conditions)
SELECT patient_id, patient_name, conditions
FROM Patients
WHERE conditions LIKE 'DIAB1%'
   OR conditions LIKE '% DIAB1%';

-- 9. LeetCode 1667 - Fix Names in a Table
-- Table: Users(user_id, name)
SELECT user_id,
       CONCAT(UPPER(LEFT(name, 1)), LOWER(SUBSTRING(name, 2))) AS name
FROM Users
ORDER BY user_id ASC;

-- 10. LeetCode 1517 - Find Users With Valid E-Mails
-- Table: Users(user_id, name, mail)
SELECT user_id, name, mail
FROM Users
WHERE mail REGEXP '^[A-Za-z][A-Za-z0-9_.-]*@leetcode\\.com$';

-- 11. LeetCode 1141 - User Activity for the Past 30 Days I
-- Table: Activity(user_id, session_id, activity_date, activity_type)
SELECT activity_date AS day,
       COUNT(DISTINCT user_id) AS active_users
FROM Activity
WHERE activity_date BETWEEN DATE_SUB('2019-07-27', INTERVAL 29 DAY) AND '2019-07-27'
GROUP BY activity_date;

-- 12. LeetCode 2356 - Number of Unique Subjects Taught by Each Teacher
-- Table: Teacher(teacher_id, subject_id, dept_id)
SELECT teacher_id,
       COUNT(DISTINCT subject_id) AS cnt
FROM Teacher
GROUP BY teacher_id;

-- 13. LeetCode 596 - Classes More Than 5 Students
-- Table: Courses(student, class)
SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(student) >= 5;

-- 14. LeetCode 1729 - Find Followers Count
-- Table: Followers(user_id, follower_id)
SELECT user_id,
       COUNT(follower_id) AS followers_count
FROM Followers
GROUP BY user_id
ORDER BY user_id ASC;

-- 15. LeetCode 619 - Biggest Single Number
-- Table: MyNumbers(num)
SELECT MAX(num) AS num
FROM (
    SELECT num
    FROM MyNumbers
    GROUP BY num
    HAVING COUNT(*) = 1
) AS single_nums;
