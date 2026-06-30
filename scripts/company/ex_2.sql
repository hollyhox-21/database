-- Задача 2

WITH RECURSIVE subordinates AS (
    SELECT e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM company.Employees e
    WHERE e.EmployeeID = 1

    UNION ALL

    SELECT e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM company.Employees e
    JOIN subordinates s ON e.ManagerID = s.EmployeeID
)
SELECT s.EmployeeID,
       s.Name                                         AS EmployeeName,
       s.ManagerID,
       d.DepartmentName,
       r.RoleName,
       (SELECT STRING_AGG(DISTINCT p.ProjectName, ', ')
        FROM company.Projects p
        WHERE p.DepartmentID = s.DepartmentID)        AS ProjectNames,
       (SELECT STRING_AGG(t.TaskName, ', ' ORDER BY t.TaskName)
        FROM company.Tasks t
        WHERE t.AssignedTo = s.EmployeeID)            AS TaskNames,
       (SELECT COUNT(*)
        FROM company.Tasks t
        WHERE t.AssignedTo = s.EmployeeID)            AS TotalTasks,
       (SELECT COUNT(*)
        FROM company.Employees e2
        WHERE e2.ManagerID = s.EmployeeID)            AS TotalSubordinates
FROM subordinates s
LEFT JOIN company.Departments d ON d.DepartmentID = s.DepartmentID
LEFT JOIN company.Roles r       ON r.RoleID = s.RoleID
ORDER BY s.Name;
