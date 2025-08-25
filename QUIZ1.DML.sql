USE  QUIZ1;
GO

--Ingresamos valores en la tbl Pais
SET IDENTITY_INSERT Pais ON;

INSERT INTO Pais (Id, Nombre) VALUES(1,'BRASIL');
INSERT INTO Pais (Id, Nombre) VALUES(2,'PERÚ');
INSERT INTO Pais (Id, Nombre) VALUES(3,'PORTUGAL');
INSERT INTO Pais (Id, Nombre) VALUES(4,'ALEMANIA');
INSERT INTO Pais (Id, Nombre) VALUES(5,'CANADÁ');
INSERT INTO Pais (Id, Nombre) VALUES(6,'JAPÓN');
INSERT INTO Pais (Id, Nombre) VALUES(7,'RUSIA');
INSERT INTO Pais (Id, Nombre) VALUES(8,'SUECIA');

SET IDENTITY_INSERT Pais OFF;


--Ingresamos valores en la tbl Autor
INSERT INTO Autor(Nombre, Id_Pais) VALUES('Paulo Coelho', 1);

INSERT INTO Autor(Nombre, Id_Pais) VALUES('Mario Vargas Llosa', 2);

INSERT INTO Autor(Nombre, Id_Pais) VALUES('José Saramago', 3);

INSERT INTO Autor(Nombre, Id_Pais) VALUES('Johann Wolfgang von Goethe', 4);

INSERT INTO Autor(Nombre, Id_Pais) VALUES('Margaret Atwood', 5);

INSERT INTO Autor(Nombre, Id_Pais) VALUES('Haruki Murakami', 6);

INSERT INTO Autor(Nombre, Id_Pais) VALUES('Fiódor Dostoyevski', 7);

INSERT INTO Autor(Nombre, Id_Pais) VALUES('Astrid Lindgren', 8);


--Ingresamos valores en la tbl Ciudad
INSERT INTO Ciudad(Ciudad, Id_Pais) VALUES('Río de Janeiro', 1);

INSERT INTO Ciudad(Ciudad, Id_Pais) VALUES('Lima', 2);

INSERT INTO Ciudad(Ciudad, Id_Pais) VALUES('Lisboa', 3);

INSERT INTO Ciudad(Ciudad, Id_Pais) VALUES('Berlín', 4);

INSERT INTO Ciudad(Ciudad, Id_Pais) VALUES('Toronto', 5);

INSERT INTO Ciudad(Ciudad, Id_Pais) VALUES('Tokio', 6);

INSERT INTO Ciudad(Ciudad, Id_Pais) VALUES('Moscú', 7);

INSERT INTO Ciudad(Ciudad, Id_Pais) VALUES('Estocolmo', 8);


--Ingresamos valores en la tbl Editorial
INSERT INTO Editorial(Editorial, Id_Ciudad) VALUES('Companhia das Letras', 1);

INSERT INTO Editorial(Editorial, Id_Ciudad) VALUES('Editorial San Marcos', 2); 

INSERT INTO Editorial(Editorial, Id_Ciudad) VALUES('Editorial Caminho', 3); 

INSERT INTO Editorial(Editorial, Id_Ciudad) VALUES('Suhrkamp Verlag', 4);

INSERT INTO Editorial(Editorial, Id_Ciudad) VALUES('House of Anansi', 5);

INSERT INTO Editorial(Editorial, Id_Ciudad) VALUES('Kodansha', 6); 

INSERT INTO Editorial(Editorial, Id_Ciudad) 
VALUES('Eksmo', 7); 

INSERT INTO Editorial(Editorial, Id_Ciudad) 
VALUES('Norstedts Förlag', 8); 
