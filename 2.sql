DROP DATABASE IF EXISTS Empresa_IERS;
CREATE DATABASE Empresa_IERS;
USE Empresa_IERS;

CREATE TABLE Departamentos (
  ID_Dep INT AUTO_INCREMENT PRIMARY KEY,
  Nombre_dep VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE Empleados (
  ID_Emp INT AUTO_INCREMENT PRIMARY KEY,
  Nombre VARCHAR(60) NOT NULL,
  Apellido VARCHAR(60) NOT NULL,
  Direccion VARCHAR(120) NOT NULL,
  Codigo_Postal VARCHAR(10) NOT NULL,
  Cargo VARCHAR(60) NOT NULL,
  Salario DECIMAL(10,2) NOT NULL,
  ID_Dep INT NOT NULL,
  CONSTRAINT fk_emp_dep
    FOREIGN KEY (ID_Dep) REFERENCES Departamentos(ID_Dep)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
);

INSERT INTO Departamentos (Nombre_dep) VALUES
('Mercadotecnia'),
('Recursos Humanos'),
('Contabilidad'),
('Sistemas'),
('Producción'),
('Ventas'),
('Almacen');

INSERT INTO Empleados (Nombre, Apellido, Direccion, Codigo_Postal, Cargo, Salario, ID_Dep) VALUES
-- Mercadotecnia (ID_Dep = 1)
('Laura','Gomez','Av. Reforma 100','50000','Analista Marketing',12000,1),
('Diego','Sanchez','Calle Centro 15','50100','Diseñador',18000,1),
('Mariana','Ruiz','Blvd. Industrial 200','50200','Coordinador',24000,1),

-- Recursos Humanos (ID_Dep = 2)
('Carlos','Hernandez','Av. Juarez 40','50010','Generalista RH',15000,2),
('Fernanda','Lopez','Calle Norte 22','50020','Reclutador',21000,2),
('Jorge','Mendoza','Priv. Los Pinos 7','50030','Jefe RH',32000,2),

-- Contabilidad (ID_Dep = 3)
('Ana','Martinez','Calle Sur 90','50040','Aux Contable',10000,3),
('Ricardo','Torres','Av. Tecnologico 12','50050','Contador',27000,3),
('Patricia','Vega','Calle Lago 300','50060','Auditor',41000,3),

-- Sistemas (ID_Dep = 4)
('Ivan','Castro','Av. Universidad 8','50070','Soporte TI',16000,4),
('Sofia','Navarro','Calle Nube 45','50080','QA',23000,4),
('Miguel','Rojas','Blvd. Data 77','50090','DevOps',48000,4),

-- Producción (ID_Dep = 5)
('Hugo','Salas','Calle Fabrica 1','50110','Operador',14000,5),
('Elena','Paredes','Calle Linea 2','50120','Supervisor',29000,5),
('Raul','Ibarra','Av. Planta 3','50130','Gerente Produccion',50000,5),

-- Ventas (ID_Dep = 6)
('Karla','Nunez','Av. Ventas 10','50140','Ejecutivo Ventas',17000,6),
('Luis','Ortega','Calle Cliente 11','50150','Vendedor',22000,6),
('Daniela','Cruz','Blvd. Comercial 12','50160','Coordinador Ventas',35000,6),

-- Almacen (ID_Dep = 7)
('Oscar','Flores','Calle Bodega 9','50170','Almacenista',13000,7),
('Brenda','Silva','Priv. Inventario 6','50180','Control Inventario',26000,7),
('Sergio','Chavez','Av. Logistica 5','50190','Jefe Almacen',40000,7);

CREATE OR REPLACE VIEW vw_empleados_detalle AS
SELECT
  e.ID_Emp,
  e.Nombre,
  e.Apellido,
  e.Direccion,
  e.Codigo_Postal,
  e.Cargo,
  e.Salario,
  e.ID_Dep,
  d.Nombre_dep AS Departamento
FROM Empleados e
JOIN Departamentos d ON e.ID_Dep = d.ID_Dep;

CREATE OR REPLACE VIEW vw_empleados_ventas_produccion AS
SELECT e.Nombre, e.Apellido
FROM Empleados e
JOIN Departamentos d ON e.ID_Dep = d.ID_Dep
WHERE d.Nombre_dep IN ('Ventas','Producción');


CREATE OR REPLACE VIEW vw_empleados_salario_mayor_20000 AS
SELECT
  e.ID_Emp,
  e.Nombre,
  e.Apellido,
  e.Cargo,
  e.Salario,
  d.Nombre_dep AS Departamento
FROM Empleados e
JOIN Departamentos d ON e.ID_Dep = d.ID_Dep
WHERE e.Salario > 20000;

SELECT * FROM vw_empleados_detalle ORDER BY Departamento, ID_Emp;
SELECT * FROM vw_empleados_ventas_produccion ORDER BY Apellido, Nombre;
SELECT * FROM vw_empleados_salario_mayor_20000 ORDER BY Salario DESC;

INSERT INTO Empleados (Nombre, Apellido, Direccion, Codigo_Postal, Cargo, Salario, ID_Dep) VALUES
('Paola','Miranda','Calle Extra 1','50210','Asistente',25000,6),  -- Ventas
('Andres','Quintero','Calle Extra 2','50220','Tecnico',25000,4);   -- Sistemas

SELECT * FROM vw_empleados_salario_mayor_20000 ORDER BY Salario DESC;
