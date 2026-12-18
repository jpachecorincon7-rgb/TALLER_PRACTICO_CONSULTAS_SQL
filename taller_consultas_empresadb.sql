USE EmpresaDB;


-- 1. Calcular el salario promedio de todos los empleados.
SELECT ROUND(AVG(Salario), 2) AS SalarioPromedio
FROM Empleado;

-- 2. Obtener el salario mas alto y el salario mas bajo de la empresa.
SELECT
    MAX(Salario) AS SalarioMaximo,
    MIN(Salario) AS SalarioMinimo
FROM Empleado;

-- 3. Contar el numero total de empleados registrados.
SELECT COUNT(*) AS TotalEmpleados
FROM Empleado;

-- 4. Calcular la suma de todos los salarios de la empresa.
SELECT SUM(Salario) AS SumaTotalSalarios
FROM Empleado;

-- 5. Determinar la edad promedio de los empleados.
SELECT ROUND(AVG(Edad), 2) AS EdadPromedio
FROM Empleado;


-- 6. Determinar cuantos empleados tiene cada departamento.
SELECT
    d.DeptID,
    d.NombreDepto,
    COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.DeptID;

-- 7. Calcular el salario promedio de cada departamento.
SELECT
    d.DeptID,
    d.NombreDepto,
    ROUND(AVG(e.Salario), 2) AS SalarioPromedio
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.DeptID;

-- 8. Mostrar los departamentos cuya cantidad de empleados sea superior a 3.
SELECT
    d.DeptID,
    d.NombreDepto,
    COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) > 3
ORDER BY CantidadEmpleados DESC, d.NombreDepto;

-- 9. Mostrar los departamentos cuyo salario promedio sea superior a $4.000.000.
SELECT
    d.DeptID,
    d.NombreDepto,
    ROUND(AVG(e.Salario), 2) AS SalarioPromedio
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING AVG(e.Salario) > 4000000
ORDER BY SalarioPromedio DESC;

-- 10. Identificar el salario maximo registrado en cada departamento.
SELECT
    d.DeptID,
    d.NombreDepto,
    MAX(e.Salario) AS SalarioMaximo
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY SalarioMaximo DESC;


-- 11. Mostrar el nombre y apellido de cada empleado junto con el nombre de su departamento.
SELECT
    e.Nombre,
    e.Apellido,
    d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto, e.Apellido, e.Nombre;

-- 12. Consultar los empleados que pertenecen al departamento de Tecnologia.
SELECT
    e.EmpID,
    e.Nombre,
    e.Apellido,
    e.Edad,
    e.Salario,
    d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia'
ORDER BY e.EmpID;

-- 13. Mostrar el nombre de cada departamento y la cantidad de empleados asociados.
SELECT
    d.NombreDepto AS Departamento,
    COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
LEFT JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY CantidadEmpleados DESC, d.NombreDepto;

-- 14. Consultar los empleados que trabajan en departamentos ubicados en el edificio principal.
SELECT
    e.EmpID,
    e.Nombre,
    e.Apellido,
    d.NombreDepto AS Departamento,
    d.Ubicacion
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%'
ORDER BY d.Ubicacion, d.NombreDepto, e.Apellido;

-- 15. Mostrar el nombre del departamento, el nombre completo del empleado y su salario,
--     ordenando los resultados por departamento y salario de mayor a menor.
SELECT
    d.NombreDepto AS Departamento,
    CONCAT(e.Nombre, ' ', e.Apellido) AS NombreCompleto,
    e.Salario
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto ASC, e.Salario DESC;




-- 16. Consultar los empleados que tienen un salario superior al salario promedio de la empresa.
SELECT
    e.EmpID,
    e.Nombre,
    e.Apellido,
    e.Salario,
    d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE e.Salario > (
    SELECT AVG(Salario)
    FROM Empleado
)
ORDER BY e.Salario DESC;

-- 17. Identificar los empleados que reciben el salario mas alto de toda la empresa.
SELECT
    e.EmpID,
    e.Nombre,
    e.Apellido,
    e.Salario,
    d.NombreDepto AS Departamento
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE e.Salario = (
    SELECT MAX(Salario)
    FROM Empleado
);

-- 18. Consultar los empleados cuyo salario sea superior al salario promedio de su respectivo departamento.
SELECT
    e.EmpID,
    e.Nombre,
    e.Apellido,
    e.Salario,
    d.NombreDepto AS Departamento,
    (
        SELECT ROUND(AVG(e2.Salario), 2)
        FROM Empleado e2
        WHERE e2.DeptID = e.DeptID
    ) AS PromedioDepto
FROM Empleado e
INNER JOIN Departamento d ON e.DeptID = d.DeptID
WHERE e.Salario > (
    SELECT AVG(e2.Salario)
    FROM Empleado e2
    WHERE e2.DeptID = e.DeptID
)
ORDER BY d.NombreDepto ASC, e.Salario DESC;

-- 19. Identificar el departamento que tiene el mayor numero de empleados.
--     (Esta solucion contempla empates; en EmpresaDB hay empate entre Tecnologia y Ventas con 4.)
SELECT
    d.DeptID,
    d.NombreDepto AS Departamento,
    COUNT(e.EmpID) AS CantidadEmpleados
FROM Departamento d
INNER JOIN Empleado e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) = (
    SELECT MAX(TotalPorDepto)
    FROM (
        SELECT COUNT(*) AS TotalPorDepto
        FROM Empleado
        GROUP BY DeptID
    ) AS ConteoDepartamentos
)
ORDER BY d.NombreDepto;
