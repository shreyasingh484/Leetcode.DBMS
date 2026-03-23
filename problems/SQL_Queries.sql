--Leetcode problem no.176 PPF-1
SELECT 
    (SELECT DISTINCT salary
     FROM Employee
     ORDER BY salary DESC
     LIMIT 1 OFFSET 1) AS SecondHighestSalary;

--Leetcode problem no.181 PPF-2
SELECT e.name AS Employee
FROM Employee e
JOIN Employee m
ON e.managerId = m.id
WHERE e.salary > m.salary;

--Leetcode problem no.178 PPF-3
SELECT 
   score,
   DENSE_RANK () OVER (ORDER BY score DESC) AS 'rank'
FROM Scores
ORDER BY score DESC;

--Leetcode problem no.184 PPF-4
SELECT d.name AS Department,
       e.name AS Employee,
       e.salary AS Salary
FROM Employee e
JOIN Department d
  ON e.departmentId = d.id
WHERE e.salary = (
    SELECT MAX(salary)
    FROM Employee
    WHERE departmentId = e.departmentId
);

--Leetcode problemproblem no.2356 PPF-5
SELECT 
    teacher_id,
    COUNT(DISTINCT subject_id) AS cnt
FROM Teacher
GROUP BY teacher_id;





