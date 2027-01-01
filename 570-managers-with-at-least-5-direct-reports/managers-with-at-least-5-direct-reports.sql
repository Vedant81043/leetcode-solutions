SELECT e.name FROM Employee e
JOIN (
    SElECT managerId
    FROM Employee
    Where managerId IS NOT NULL
    GRoup BY managerId
    HAVING COUNT(*)>=5
    ) AS m
    ON e.id=m.managerId;