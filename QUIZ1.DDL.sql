CREATE DATABASE QUIZ1;
GO
USE QUIZ1;


DROP TABLE IF EXISTS LibroAutor;
DROP TABLE IF EXISTS LibroTema;
DROP TABLE IF EXISTS Tema;
DROP TABLE IF EXISTS Libro;
DROP TABLE IF EXISTS Editorial;
DROP TABLE IF EXISTS Ciudad;
DROP TABLE IF EXISTS Autor;
DROP TABLE IF EXISTS Pais;

-- tbl Pais
CREATE TABLE Pais(
    Id INT IDENTITY NOT NULL,
    Nombre VARCHAR(80) NOT NULL
)

--Agregar clave primaria de ka tabla PAIS
ALTER TABLE Pais
	ADD CONSTRAINT pk_Pais_Id PRIMARY KEY(Id)


CREATE UNIQUE INDEX ix_Pais_Nombre ON Pais(Nombre);


-- tbl Autor
CREATE TABLE Autor(
    Id INT IDENTITY PRIMARY KEY NOT NULL,
    Nombre VARCHAR(70) NOT NULL,
    Id_Pais INT NOT NULL,
    FOREIGN KEY(Id_Pais) REFERENCES Pais(Id)
);

CREATE UNIQUE INDEX ix_autor_nombre ON Autor(Nombre);

-- tbl Ciudad
CREATE TABLE Ciudad(
    Id INT IDENTITY PRIMARY KEY NOT NULL,
    Ciudad VARCHAR(70) NOT NULL,
    Id_Pais INT NOT NULL,
    FOREIGN KEY(Id_Pais) REFERENCES Pais(Id)
);

CREATE UNIQUE INDEX ix_ciudad_ciudad ON Ciudad(Ciudad);

-- tbl Editorial
CREATE TABLE Editorial(
    Id INT IDENTITY PRIMARY KEY NOT NULL,
    Editorial VARCHAR(70) NOT NULL,
    Id_Ciudad INT NOT NULL,
    FOREIGN KEY(Id_Ciudad) REFERENCES Ciudad(Id)
);

CREATE UNIQUE INDEX ix_editorial_editorial ON Editorial(Editorial);

-- tbl Libro
CREATE TABLE Libro(
    Id INT IDENTITY PRIMARY KEY NOT NULL,
    Titulo VARCHAR(70) NOT NULL,
    Edicion INT NOT NULL,
    Año INT,
    Id_Editorial INT NOT NULL,
    Paginas INT,
    Referencia VARCHAR(70) NOT NULL,   -- <== cambiado
    ISBN INT NOT NULL,
    FOREIGN KEY(Id_Editorial) REFERENCES Editorial(Id)
);

CREATE UNIQUE INDEX ix_Libro_titulo ON Libro(Titulo);
CREATE UNIQUE INDEX ix_Libro_referencia ON Libro(Referencia);  
CREATE UNIQUE INDEX ix_Libro_ISBN ON Libro(ISBN);

-- tbl LibroTema
CREATE TABLE LibroTema(
    Id_Libro INT NOT NULL,
    Id_Tema INT NOT NULL,
    PRIMARY KEY(Id_Libro, Id_Tema),
    FOREIGN KEY(Id_Tema) REFERENCES Tema(Id),
    FOREIGN KEY(Id_Libro) REFERENCES Libro(Id)
);

-- tbl LibroAutor
CREATE TABLE LibroAutor(
    Id_Libro INT NOT NULL,
    Id_Autor INT NOT NULL,
    PRIMARY KEY(Id_Libro, Id_Autor),
    FOREIGN KEY(Id_Autor) REFERENCES Autor(Id),
    FOREIGN KEY(Id_Libro) REFERENCES Libro(Id)
);
