
SELECT DB_NAME() AS BaseActual;

SELECT name 
FROM sys.tables;

USE Ferias;
GO

CREATE OR ALTER PROCEDURE reporte
AS
BEGIN
    SET NOCOUNT ON;

    
    SELECT e.nombre AS Empresa, pa.tematica AS Pabellon, pr.nombre AS Producto
    FROM Empresa e
    INNER JOIN Stand s ON s.id_empresa = e.id
    INNER JOIN Pabellones pa ON pa.id_stand = s.id
    INNER JOIN Productos pr ON pr.id = s.id_productos
    ORDER BY e.nombre, pa.tematica, pr.nombre;

    SELECT v.nombre AS Visitante, v.T_entrada AS TipoEntrada, ch.tipo AS TipoCharla
    FROM Visitantes v
    INNER JOIN charla_visitante cv ON cv.id_visitantes = v.id
    INNER JOIN Charlas ch ON ch.id = cv.id_charla;

    SELECT r.nombre AS Responsable, p.nombre AS Producto, e.nombre AS Empresa
    FROM Responsable r
    INNER JOIN Productos p ON p.id_responsable = r.id
    INNER JOIN Stand s ON s.id_productos = p.id
    INNER JOIN Empresa e ON e.id = s.id_empresa;
END;
GO

EXEC reporte;


