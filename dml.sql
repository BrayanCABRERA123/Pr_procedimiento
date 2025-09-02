


USE Ferias;
GO

CREATE OR ALTER PROCEDURE dml
AS
BEGIN
    SET NOCOUNT ON;

   INSERT INTO Feria (id, ciudad, f_inicio, f_fin) VALUES
 (1, 'Bucaramanga', '2007-09-15', '2007-09-20'),
 (2, 'Medellin', '2008-09-22', '2008-09-30'),
 (3, 'Neiva', '2009-08-28', '2009-09-05'),
 (4, 'Bogota', '2010-03-01', '2010-03-15'),
 (5, 'Santander', '2010-04-20', '2010-04-28'),
 (6, 'Valle', '2010-05-21', '2010-05-29'),
 (7, 'Cauca', '2010-06-10', '2010-06-20'),
 (8, 'Cali', '2010-07-11', '2010-07-19'),
 (9, 'Pasto', '2010-08-07', '2010-08-14'),
 (10, 'Cartagena', '2010-09-01', '2010-09-07');


 INSERT INTO Responsable (id, nombre) VALUES
 (1, 'Brayan'),
 (2, 'Stiven'),
 (3, 'Laura'),
 (4, 'Carlos'),
 (5, 'Paola'),
 (6, 'Andrea'),
 (7, 'Luis'),
 (8, 'Diana'),
 (9, 'Jorge'),
 (10, 'Camila');


 INSERT INTO Productos (id, nombre, tipo, id_responsable) VALUES
 (1, 'Portátil', 'Hardware', 1),
 (2, 'Apps', 'Software', 2),
 (3, 'Tablet', 'Hardware', 3),
 (4, 'Monitor', 'Hardware', 4),
 (5, 'Licencia', 'Software', 5),
 (6, 'Router', 'Hardware', 6),
 (7, 'Servidor', 'Hardware', 7),
 (8, 'Antivirus', 'Software', 8),
 (9, 'tv', 'Hardware', 9),
 (10, 'Mouse', 'Hardware', 10);


 INSERT INTO Empresa (id, nombre, tipo, id_feria) VALUES
 (1, 'Indigo', 'Empresa', 1),
 (2, 'Entidad', 'Institución', 2),
 (3, 'UNAC', 'Empresa', 3),
 (4, 'Maria Triana', 'Institucion', 4),
 (5, 'Bitcoin', 'Empresa', 5),
 (6, 'Monitoreos', 'Corporación', 6),
 (7, 'Tecnologie', 'Institución', 7),
 (8, 'SRC', 'Empresa', 8),
 (9, 'Louse', 'Empresa', 9),
 (10, 'mariabd', 'Empresa', 10);


 INSERT INTO Stand (id, nombre, id_empresa, id_productos) VALUES
 (1, 'A1', 1, 1),
 (2, 'B1', 2, 2),
 (3, 'C1', 3, 3),
 (4, 'D1', 4, 4),
 (5, 'E1', 5, 5),
 (6, 'F1', 6, 6),
 (7, 'G1', 7, 7),
 (8, 'H1', 8, 8),
 (9, 'I1', 9, 9),
 (10, 'J1', 10, 10);


 INSERT INTO Pabellones (id, tematica, id_stand, capacidad) VALUES
 (1, 'Software', 1, 1000),
 (2, 'Hardware', 2, 900),
 (3, 'Innovacion', 3, 800),
 (4, 'Educacion', 4, 700),
 (5, 'Empresas', 5, 600),
 (6, 'Emprendimiento', 6, 500),
 (7, 'Redes', 7, 400),
 (8, 'Seguridad', 8, 300),
 (9, 'ciberseguridad', 9, 200),
 (10, 'seguridad de identidad', 10, 100);


 INSERT INTO Visitantes (id, nombre, correo, T_entrada) VALUES
 (1, 'Maria Teresa', 'maria@gmail.com', 'VIP'),
 (2, 'Juan Perez', 'juan@gmail.com', 'General'),
 (3, 'Ana Lucia', 'ana@gmail.com', 'VIP'),
 (4, 'Carlos Patiño', 'carlos@gmail.com', 'General'),
 (5, 'Estefania', 'este@gmail.com', 'VIP'),
 (6, 'Pablo patiño', 'pablo@gmail.com', 'General'),
 (7, 'Florez', 'florez@gmail.com', 'VIP'),
 (8, 'petro', 'petro@gmail.com', 'General'),
 (9, 'Stephanie', 'teffy@gmail.com', 'VIP'),
 (10, 'Brayan', 'Brayan@gmail.com', 'General');


 INSERT INTO Charlas (id, tipo, patrocinador, f_inicio, f_fin) VALUES
 (1, 'Conferencia', 'KLOP', '2007-09-15', '2007-09-20'),
 (2, 'Taller', 'Univer', '2008-10-01', '2008-10-03'),
 (3, 'Talleres eva', 'SoftCo', '2009-11-05', '2009-11-06'),
 (4, 'Charla sancionatoria', 'TechHub', '2010-03-01', '2010-03-02'),
 (5, 'Panel 3D', 'Barca', '2010-04-20', '2010-04-21'),
 (6, 'Bim', 'liverpool', '2010-05-25', '2010-05-26'),
 (7, 'Web sitio', 'Fc miami', '2010-06-10', '2010-06-11'),
 (8, 'Charla Técnica', 'Red', '2010-07-11', '2010-07-12'),
 (9, ' Tecnológica', 'IndigO', '2010-08-07', '2010-08-08'),
 (10, 'Cierre Feria', 'DigitalCAR', '2010-09-06', '2010-09-07');


 INSERT INTO charla_visitante (id_charla, id_visitantes) VALUES
 (1, 1),
 (2, 2),
 (3, 3),
 (4, 4),
 (5, 5),
 (6, 6),
 (7, 7),
 (8, 8),
 (9, 9),
 (10, 9);
END;
GO
EXEC dml;

