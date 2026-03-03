
-- ============================================
-- PW Skills SQL Functions Assignment (MySQL)
-- ============================================

DROP TABLE IF EXISTS students;

-- Create Table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    course VARCHAR(50),
    score INT,
    attendance INT,
    city VARCHAR(50),
    join_date DATE
);

-- Insert Data
INSERT INTO students VALUES
(1, 'Amit', 'Data Science', 85, 90, 'Mumbai', '2023-06-15'),
(2, 'Neha', 'Data Science', 92, 88, 'Delhi', '2023-07-10'),
(3, 'Rahul', 'Web Dev', 78, 95, 'Mumbai', '2023-05-20'),
(4, 'Sneha', 'Web Dev', 88, 80, 'Bengaluru', '2023-08-01'),
(5, 'Karan', 'AI', 95, 85, 'Hyderabad', '2023-09-12'),
(6, 'Priya', 'AI', 70, 75, 'Mumbai', '2023-04-25'),
(7, 'Rohit', 'Data Science', 89, 92, 'Delhi', '2023-03-18'),
(8, 'Anjali', 'Web Dev', 82, 78, 'Mumbai', '2023-02-11');

-- ============================================
-- Question 1: Ranking based on score (highest first)
SELECT name, score,
RANK() OVER (ORDER BY score DESC) AS ranking
FROM students;

-- Question 2: Show score and previous student's score
SELECT name, score,
LAG(score) OVER (ORDER BY score DESC) AS previous_score
FROM students;

-- Question 3: Uppercase names & extract month name
SELECT UPPER(name) AS name_upper,
MONTHNAME(join_date) AS join_month
FROM students;

-- Question 4: Name and next student's attendance (ordered by attendance)
SELECT name, attendance,
LEAD(attendance) OVER (ORDER BY attendance DESC) AS next_attendance
FROM students;

-- Question 5: Assign into 4 performance groups
SELECT name, score,
NTILE(4) OVER (ORDER BY score DESC) AS performance_group
FROM students;

-- Question 6: Row number per course based on attendance
SELECT name, course, attendance,
ROW_NUMBER() OVER (PARTITION BY course ORDER BY attendance DESC) AS row_num
FROM students;

-- Question 7: Days enrolled (Assume current date = '2025-01-01')
SELECT name,
DATEDIFF('2025-01-01', join_date) AS days_enrolled
FROM students;

-- Question 8: Format join_date as "Month Year"
SELECT name,
DATE_FORMAT(join_date, '%M %Y') AS formatted_date
FROM students;

-- Question 9: Replace Mumbai with MUM
SELECT name,
REPLACE(city, 'Mumbai', 'MUM') AS city_display
FROM students;

-- Question 10: Highest score per course using FIRST_VALUE()
SELECT name, course, score,
FIRST_VALUE(score) OVER (PARTITION BY course ORDER BY score DESC) AS highest_score_in_course
FROM students;

