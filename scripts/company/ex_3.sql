-- Задача 3

WITH RECURSIVE descendants AS (
    -- стартовая выборка: прямые подчинённые (пары начальник -> подчинённый)
    SELECT e.ManagerID AS ancestor, e.EmployeeID AS descendant
    FROM company.Employees e
    WHERE e.ManagerID IS NOT NULL

    UNION ALL

    -- спускаемся ниже по дереву
    SELECT dsc.ancestor, e.EmployeeID
    FROM descendants dsc
    JOIN company.Employees e ON e.ManagerID = dsc.descendant
),
sub_counts AS (
    SELECT ancestor AS EmployeeID, COUNT(*) AS total_subordinates
    FROM descendants
    GROUP BY ancestor
)
SELECT e.EmployeeID,
       e.Name                                         AS EmployeeName,
       e.ManagerID,
       d.DepartmentName,
       r.RoleName,
       (SELECT STRING_AGG(DISTINCT p.ProjectName, ', ')
        FROM company.Projects p
        WHERE p.DepartmentID = e.DepartmentID)        AS ProjectNames,
       (SELECT STRING_AGG(t.TaskName, ', ' ORDER BY t.TaskName)
        FROM company.Tasks t
        WHERE t.AssignedTo = e.EmployeeID)            AS TaskNames,
       sc.total_subordinates
FROM company.Employees e
JOIN company.Roles r            ON r.RoleID = e.RoleID
JOIN sub_counts sc              ON sc.EmployeeID = e.EmployeeID
LEFT JOIN company.Departments d ON d.DepartmentID = e.DepartmentID
WHERE r.RoleName = 'Менеджер'
  AND sc.total_subordinates > 0
ORDER BY e.Name;
