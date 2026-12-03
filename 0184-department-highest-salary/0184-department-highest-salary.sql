# Write your MySQL query statement below
SELECT
    d.name AS Department,
    e.name AS Employee,
    e.Salary
FROM Employee e
INNER JOIN Department d
    ON e.DepartmentId = d.id
WHERE e.Salary = (
    SELECT MAX(e2.Salary)
    FROM Employee e2
    WHERE e2.DepartmentId = e.DepartmentId
);