
# Fichero para la solución del Caso Práctico de "Bases de datos". 

# Modifíquelo para incluir el codigo necesario para llevar a cabo los pasos necesarios para
# resolver los distintos apartados. Debe incluir comentarios con explicaciones del código
# propuesto.


-- Si existe, borrar la base de datos CADENAFARMACIAS:

DROP DATABASE IF EXISTS CADENAFARMACIAS;

-- Crear la base de datos CADENAFARMACIAS:

CREATE DATABASE IF NOT EXISTS CADENAFARMACIAS;

-- Usar la base de datos CADENAFARMACIAS: 

USE CADENAFARMACIAS;


#################################################################################################
# 1. Cree la base de datos con las tablas que se extraen del diagrama E-R presentado y del propio 
#    enunciado del problema.
#################################################################################################

CREATE TABLE farmacia (
    ID          int UNSIGNED,
    nombre      varchar(30) NOT NULL,
    direccion   varchar(30) NOT NULL,
    PRIMARY KEY (ID)
);

CREATE TABLE medicamento (
    ID          int UNSIGNED,
    nombre      varchar(30) NOT NULL,
    precio      numeric(6,2) NOT NULL,
    descripción varchar(50) NOT NULL,
    PRIMARY KEY (ID)
);

CREATE TABLE farmacia_tiene_medicamento(
    ID_F int UNSIGNED,
    ID_M int UNSIGNED,
    stock int UNSIGNED NOT NULL,
    stock_minimo int UNSIGNED DEFAULT 100,
    PRIMARY KEY (ID_F, ID_M),
    FOREIGN KEY (ID_F) REFERENCES farmacia(ID),
    FOREIGN KEY (ID_M) REFERENCES medicamento(ID)
);

CREATE TABLE pedidos (
    ID int UNSIGNED,
    fecha date NOT NULL,
    ID_F int UNSIGNED,
    PRIMARY KEY (ID),
    FOREIGN KEY (ID_F) REFERENCES farmacia(ID)
);

CREATE TABLE detalle_pedido (
	ID_P int UNSIGNED,
    ID_medicamento int UNSIGNED,
    cantidad int UNSIGNED,
    precio numeric(6,2),
    PRIMARY KEY (ID_medicamento, ID_P),
    FOREIGN KEY (ID_P) REFERENCES pedidos(ID),
    FOREIGN KEY (ID_medicamento) REFERENCES medicamento(ID)
);

CREATE TABLE cliente (
    ID int UNSIGNED,
    nombre varchar(30),
    PRIMARY KEY (ID)
);

CREATE TABLE cliente_compra_medicamento (
    ID_C int UNSIGNED,
    ID_M int UNSIGNED,
    fecha timestamp, -- timestamp para que almacene la hora tambien y pueda comprar varias veces el mismo el mismo medicamento.
    precio numeric(6,2),
    PRIMARY KEY (ID_C, ID_M, fecha),            #fecha forma parte de clave primaria porque 
    FOREIGN KEY (ID_C) REFERENCES cliente(ID),  #un cliente puede comprar varias veces el mismo medicamento
    FOREIGN KEY (ID_M) REFERENCES medicamento(ID)
);

################################################################################################
# 2. Rellene las tablas creadas con algunos datos de ejemplo.
#################################################################################################

-- Relleno la tabla farmacia
-- ----------------------------
INSERT INTO farmacia VALUES 
 (1,'Avenida','Avenida de España, 3'),
 (2,'Puñal','Carretera Madrid, 125'),
 (3,'El Pilar','Calle Santiago, 16'),
 (4,'Ponte Bueno','Carretera de Albaladejo, km 6'),
 (5,'Mata Sanos','Calle fin del mundo, 25'),
 (6,'Clembuterol','Calle Poniente, 3');


 -- Relleno la tabla medicamento
 -- -----------------------------
 INSERT INTO medicamento 
    (ID,    nombre,         precio, descripción) VALUES 
    (1,     'Aspirina',     35,    'Medicamento que reduce el dolor.'),
    (2,     'Simvastatina', 40,      'Para controlar el colesterol.'),
    (3,     'Omeprazol',    32.5,   'Para la acidez de estómago.'),
    (4,     'Lexotiroxina', 23.0,   'Para reemplazar la tiroxina.'),
    (5,     'Ramipril',     95.0,   'Para la hipertensión. '),
    (6,     'Amlodipina',   18.0,   'Para la hipertensión y la angina.'),
    (7,     'Paracetamol',  22.0,   'Para aliviar el dolor, nuevo proceso.'),
    (8,     'Atorvastatin', 99.0,   'Para controlar el colesterol.'),
    (9,     'Focusin',  	 62.0,   'Nuevo focusin, para enfocarse.');


 -- Relaciono farmacia con medicamento
 -- -----------------------------------
 INSERT INTO farmacia_tiene_medicamento
    (ID_F,  ID_M,   stock) VALUES
    (1,     8,      10),
    (1,     2,      51),
    (2,     7,      5),
    (2,     1,      4),
    (3,     6,      11),
    (4,     5,      9),
    (5,     4,      2),
    (6,     3,      150),
    -- Relleno con stock de focusin todas las farmacias, para que me de resultado en el 3.3
    (1,     9,      5),
    (2,     9,      6),
    (3,     9,      8),
    (4,     9,      9),
    (5,     9,      4),
    (6,     9,      50);


 -- Relleno pedido
 -- --------------
 INSERT INTO pedidos
    (ID,    fecha,      ID_F) VALUES
    (1,     '2022-02-01', 5),
    (2,     '2019-05-15', 3),
    (3,     '2020-10-25', 3),
    (4,     '2022-12-01', 6),
    (5,     '2021-08-12', 2),
    (6,     '2023-04-23', 5),
    (7,     '2023-04-22', 5),
    (8,     '2021-08-12', 5),
    (9,     '2021-08-12', 5),
    (10,    '2019-05-15', 1),
    (11,    '2019-05-15', 2),
    (12,    '2019-05-15', 3),
    (13,    '2019-05-15', 4),
    (14,    '2019-05-15', 5),
    (15,    '2019-05-15', 6),
    (16,    '2019-05-15', 5),
    (17,    '2019-05-15', 6);

-- Relleno detalle_pedido
-- -----------------------
INSERT INTO detalle_pedido
    (ID_P,  ID_medicamento, cantidad,   precio) VALUES
    (1,     1,              200,        35.0),
    (5,     1,              100,        33.0),
    (2,     1,              100,        34.0),
    (7,		2,					 50,			 39),
    (9,		2,					 50,			 39),
    (10,    2,              100,        41.0),
    (1,     2,              50,         40),
	 (6,     3,              20,         40),
    (4,     3,              100,        34.0),
    (9,		3,					 50,			 39),
    (5,     4,              100,        34.0),
    (4,     4,              80,         25.0),
    (13,    5,              100,        70.0),
    (7,		5,					 300,			 59),
    (8,		5,					 50,			 65),
    (2,     6,              100,        50.0),
    (3,     6,              100,        44.0),
    (6,     6,              360,        48),
    (5,     7,              100,        70.0),
    (6,     8,              25,         100),
    (10,    8,              100,        70.0),
    (1,     8,              150,        99.0),
    (3,     8,              75,         90),
    (5,     9,              10,         95.0),
    (1,     9,              100,        70.0),
    (2,     9,              100,        70.0),
    (13,    9,              100,        70.0),
    (4,     9,              100,        70.0),
    (16,    9,              100,        70.0),
    (17,    9,              100,        70.0),
    (10,    9,              100,        70.0);

 -- Relleno la tabla cliente
 -- -------------------------
INSERT INTO cliente
    (ID,    nombre) VALUES
    (1,     'Juan Luis'),
    (2,     'Diana'),
    (3,     'Leo'),
    (4,     'Nico'),
    (5,     'Dani');

-- Relleno la tabla cliente_compra_medicamento
-- --------------------------------------------
INSERT INTO cliente_compra_medicamento 
    (ID_C, 	ID_M, 	fecha, 			precio) VALUES
    (1,     1,      '2021-02-10',   35),
    (1,     1,      '2022-02-10',   50),
    (1,     4,      '2023-02-10',   50),
    (2,     1,      '2019-02-10',   32),
    (2,     4,      '2020-02-10',   85),
    (3,     1,      '2018-02-10',   65),
    (4,     1,      '2015-02-10',   40),
    -- METO MUCHAS COMPRAS DEL 1 PARA QUE ME SALGA EN LAS CONSULTAS DE LUEGO
    (5,     1,    	'2010-02-10',	25),
    (4,		1,			'2019-05-10',	30),
    (3,		1,			'2018-07-02',	30),
    (5,		1,			'2012-09-03',	30),
    (1,		1,			'2016-10-05',	30),
    (2,		1,			'2019-11-25',	30),
    (4,		1,			'2011-05-15',	30),
    (1,		1,			'2010-02-26',	30),
    (1,		1,			'2013-04-16',	30),
    (2,		1,			'2015-08-13',	30),
    (3,		1,			'2014-11-21',	30),
    (4,		1,			'2017-12-20',	30),
    (4,		1,			'2011-03-19',	30),
    (3,		1,			'2010-01-09',	30);

#################################################################################################
# 3. Una vez poblada la base de datos con algunos ejemplos, realice las siguientes consultas:
################################################################################################# 


# 3.1.	Seleccionar los nombres y precios de todos los medicamentos.

SELECT nombre, precio
FROM medicamento;


# 3.2.	Seleccionar todos los medicamentos que tengan un precio mayor a 50 euros.

SELECT *
FROM medicamento
WHERE precio > 50;

# 3.3.	Seleccionar todos los medicamentos que tengan un precio mayor a 50 euros y 
#       que estén disponibles en inventario para todas las sucursales.

-- TODO: Esto se debe poder implementar mas facilmente.
SELECT *
FROM medicamento,  (SELECT ID_M, COUNT(ID_F) as 'NUM_FARMACIAS' -- NUMERO DE FARMACIAS QUE TIENEN EL Medicamento CONCRETO
                    FROM farmacia_tiene_medicamento
                    WHERE farmacia_tiene_medicamento.stock > 0 
                    GROUP BY ID_M) AS FarmaciasConStock
WHERE   medicamento.ID = FarmaciasConStock.ID_M AND 
        medicamento.precio > 50 AND 
        NUM_FARMACIAS = (SELECT COUNT(ID) FROM farmacia); -- NUMERO DE FARMACIAS QUE HAY EN LA CADENA

# 3.4.	Seleccionar todos los pedidos realizados por una sucursal en particular.

SELECT farmacia.ID AS farmacia, farmacia.nombre, pedidos.ID as pedido, pedidos.fecha
FROM farmacia, pedidos
WHERE farmacia.ID = 5 AND farmacia.ID = pedidos.ID_F; -- TODO: Preguntar si hay que identificarla por el nombre

# 3.5.	Seleccionar todos los pedidos realizados por una sucursal en particular en 
#       una tabla de pedidos que estén pendientes de ser recibidos. Se asume que un 
#       pedido está pendiente de entrega cuando la fecha del pedido es inferior a una semana 
#       respecto a la fecha actual.

SELECT farmacia.ID AS farmacia, farmacia.nombre, pedidos.ID as pedido, medicamento.nombre, pedidos.fecha
FROM farmacia, pedidos, detalle_pedido, medicamento
WHERE farmacia.ID = 5 AND 
		pedidos.ID = detalle_pedido.ID_P AND 
      detalle_pedido.ID_medicamento = medicamento.ID AND 
      TIMESTAMPDIFF(DAY, pedidos.fecha, CURDATE()) < 7 
		ORDER BY pedidos.ID;

# 3.6.	Seleccionar el nombre y la cantidad de todos los medicamentos que ha pedido 
#       una sucursal en un periodo de tiempo específico.

SELECT pedidos.id as numero_pedido, medicamento.nombre, detalle_pedido.cantidad
FROM farmacia, pedidos, detalle_pedido, medicamento
WHERE farmacia.ID = 5 AND
		farmacia.ID = pedidos.ID_F AND 
   	pedidos.ID = detalle_pedido.ID_P AND 
      ID_medicamento = medicamento.ID AND
      pedidos.fecha > '2021-01-01' AND
      pedidos.fecha < '2022-01-01';


# 3.7.	Seleccionar todos los medicamentos que estén disponibles en inventario 
#       y que hayan sido vendidos más de 10 veces.

SELECT DISTINCT medicamento.*
FROM medicamento, farmacia_tiene_medicamento, (SELECT cliente_compra_medicamento.ID_M as ID_M, count(ID_M) AS ventas
																FROM cliente_compra_medicamento
																GROUP BY ID_M) AS ventas_medicamentos
WHERE medicamento.ID = farmacia_tiene_medicamento.ID_M AND 
		farmacia_tiene_medicamento.ID_M = ventas_medicamentos.ID_M AND 
      farmacia_tiene_medicamento.stock > 0 AND
      ventas > 10;

# 3.8.	Seleccionar el nombre y la descripción de todos los medicamentos que tengan 
#       una descripción que contenga la palabra "nuevo" en una tabla de productos.

SELECT nombre, descripción
FROM medicamento
WHERE descripción like '%nuevo%';

################################################################################################################# 
# 4.	Implemente el disparador que se presenta en el enunciado. A continuación, debe realizar 
#       diferentes actualizaciones del stock de medicamentos para comprobar el correcto funcionamiento 
#       del disparador
#################################################################################################################

-- DROP TRIGGER IF EXISTS stock_suficiente;

delimiter |
CREATE TRIGGER stock_suficiente AFTER UPDATE ON farmacia_tiene_medicamento
FOR EACH ROW 
	BEGIN 
	 	DECLARE stock_min INT;
	 	DECLARE nuevo_id INT;
      DECLARE fecha_ultimo_pedido DATE;
      DECLARE meses_desde_ultimo_pedido INT UNSIGNED;
      DECLARE precio_fecha_pedido NUMERIC(6,2);
	 	
		SET nuevo_id = (SELECT MAX(ID) FROM pedidos) + 1;
		SET stock_min = NEW.stock_minimo;
      SET fecha_ultimo_pedido = (SELECT MAX(fecha) 
												FROM pedidos, detalle_pedido 
                                    WHERE pedidos.ID=detalle_pedido.ID_P AND
                                    detalle_pedido.id_medicamento = NEW.id_m AND
                                    pedidos.ID_F=NEW.ID_F);
		SET precio_fecha_pedido = (SELECT precio FROM medicamento WHERE ID= new.ID_M);
		-- CALCULO LOS MESES QUE HAN PASADO DESDE QUE SE PIDIÓ PARA DECIDIR SI HAY ALGÚN
		-- PEDIDO EN CURSO Y NO REPETIR PEDIDOS.
		IF fecha_ultimo_pedido IS NULL then
			SET meses_desde_ultimo_pedido = 4294967295;
		ELSE
			SET meses_desde_ultimo_pedido = timestampdiff(MONTH, fecha_ultimo_pedido, CURDATE());
      END IF;
	 			
	 	IF NEW.stock < NEW.stock_minimo and  meses_desde_ultimo_pedido > 2 THEN
	 		INSERT INTO pedidos 
				(ID, 		fecha, 		ID_F) VALUES 
                (nuevo_id, 	CURDATE(), 	NEW.ID_F);
	 		INSERT INTO detalle_pedido
				(ID_P,		ID_medicamento, cantidad, 		precio) VALUES 
                (nuevo_id, 	NEW.ID_M, 		stock_min*2, 	precio_fecha_pedido);
		END IF;
	END;
|
delimiter ;

UPDATE farmacia_tiene_medicamento
SET stock=stock-1
WHERE ID_M=9 and id_f=6;

-- REPETIMOS LA MISMA ACTUALIZACIÓN PARA COMPROBAR 
-- QUE NO VUELVE A HACER EL PEDIDO RECIEN HECHO.
UPDATE farmacia_tiene_medicamento
SET stock=stock-1
WHERE ID_M=9 and id_f=6;

-- MISMO MEDICAMENTO DISTINTA FARMACIA,
-- SI INSERTA EL PEDIDO
UPDATE farmacia_tiene_medicamento
SET stock=stock-1
WHERE ID_M=9 and id_f=5;

-- MISMA FARMACIA DISTITO MEDICAMENTO
-- TAMBIEN INSERTA EL PEDIDO
UPDATE farmacia_tiene_medicamento
SET stock=stock-1
WHERE ID_M=4 and id_f=5;

-- LA SIGUIENTE ACTUALIZACIÓN ES DE UN MEDICAMENTO
-- CON SUFICIENTE STOCK
UPDATE farmacia_tiene_medicamento
SET stock=stock-1
WHERE ID_M=3 and ID_F=6;

