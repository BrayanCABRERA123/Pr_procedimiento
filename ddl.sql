

USE Ferias;
GO

CREATE OR ALTER PROCEDURE ddl
AS
BEGIN
    
    CREATE TABLE Feria (
        id INT PRIMARY KEY,
        ciudad VARCHAR(100) UNIQUE NOT NULL,
        f_inicio DATE NOT NULL,
        f_fin DATE
    );

    CREATE TABLE Empresa(
        id INT PRIMARY KEY,
        nombre VARCHAR(100) NOT NULL,
        tipo VARCHAR(100),
        id_feria INT,
        FOREIGN KEY (id_feria) REFERENCES Feria(id)
    );

    CREATE TABLE Responsable (
        id INT PRIMARY KEY,
        nombre VARCHAR(100) NOT NULL
    );

    CREATE TABLE Productos (
        id INT PRIMARY KEY,
        nombre VARCHAR(100) NOT NULL,
        tipo VARCHAR(100) NOT NULL,
        id_responsable INT,
        FOREIGN KEY (id_responsable) REFERENCES Responsable(id)
    );

    CREATE TABLE Stand (
        id INT PRIMARY KEY,
        nombre VARCHAR(100) NOT NULL,
        id_empresa INT,
        id_productos INT,
        FOREIGN KEY (id_empresa) REFERENCES Empresa(id),
        FOREIGN KEY (id_productos) REFERENCES Productos(id)
    );

    CREATE TABLE Pabellones (
        id INT PRIMARY KEY,
        tematica VARCHAR(100) NOT NULL,
        id_stand INT,
        capacidad INT NOT NULL,
        FOREIGN KEY (id_stand) REFERENCES Stand(id)
    );

    CREATE TABLE Visitantes (
        id INT PRIMARY KEY,
        nombre VARCHAR(100) NOT NULL,
        correo VARCHAR(50) UNIQUE NOT NULL,
        T_entrada VARCHAR(100) NOT NULL
    );

    CREATE TABLE Charlas(
        id INT PRIMARY KEY,
        tipo VARCHAR(100) NOT NULL,
        patrocinador VARCHAR(50),
        f_inicio DATE NOT NULL,
        f_fin DATE
    );

    CREATE TABLE charla_visitante(
        id_charla INT,
        id_visitantes INT,
        FOREIGN KEY (id_charla) REFERENCES Charlas(id),
        FOREIGN KEY (id_visitantes) REFERENCES Visitantes(id)
    );
END;
GO


EXEC ddl;



