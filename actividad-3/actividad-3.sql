-- Active: 1795827080723@@127.0.0.1@3306@geografia
USE geografia;
--Pregunta 1
select * from pais where nombre Like '%ia'
order by nombre;

---Pregunta 2
select
    c.id_ciudad,
    c.codigo_divipola,
    c.nombre as ciudad,
    d.nombre as departamento,
    d.codigo_iso3166_2 AS codigo_internacional_departamento
from ciudad c
join departamento d on c.id_departamento = d.id_departamento
where d.codigo_iso3166_2 = 'CO-VAC'
ORDER BY c.nombre;

--Pregunta 3
select p.id_pais,
    p.codigo_iso2,
    p.codigo_iso3,
    p.nombre as pais_o_territorio,
    co.nombre as continente

from pais p
join continente co on p.id_continente = co.id_continente
left JOIN departamento d on p.id_pais = d.id_pais
where d.id_departamento is null
order by p.nombre;

--Pregunta 4
with conteo_colombia AS (
    select d.id_departamento,
           d.codigo_iso3166_2,
           d.nombre as departamento,
           d.tipo,
           count(c.id_ciudad) as cantidad_ciudades
    from departamento d
    join pais p on d.id_pais = p.id_pais
    left join ciudad c on d.id_departamento = c.id_departamento
    where p.codigo_iso2 = 'CO'
    group by d.id_departamento, d.codigo_iso3166_2, d.nombre, d.tipo
)
select codigo_iso3166_2,
       departamento as division_administrativa,
       tipo,
       cantidad_ciudades,
       ROUND((SELECT AVG(cantidad_ciudades) FROM conteo_colombia), 2) AS promedio_colombia
FROM conteo_colombia
WHERE cantidad_ciudades > (SELECT AVG(cantidad_ciudades) FROM conteo_colombia)
ORDER BY cantidad_ciudades DESC, division_administrativa ASC;

--PREPARACION COMUN
--C2
alter TABLE ciudad
add COLUMN superficie_km2 DECIMAL(10, 2) DEFAULT NULL;
add CONSTRAINT chk_ciudad_superficie CHECK (superficie_km2 > 0);

describe ciudad;
select * from ciudad;
--C3
ALTER TABLE ciudad
ADD COLUMN activo TINYINT(1) NOT NULL DEFAULT 1,
ADD CONSTRAINT chk_ciudad_activo CHECK (activo IN (0, 1));

DESCRIBE ciudad;
SELECT activo, COUNT(*) AS cantidad FROM ciudad GROUP BY activo;

-- C4
ALTER TABLE ciudad
ADD COLUMN anio_referencia SMALLINT UNSIGNED NULL DEFAULT NULL;

DESCRIBE ciudad;

--C5
ALTER TABLE ciudad
MODIFY COLUMN nombre VARCHAR(200) NOT NULL;

DESCRIBE ciudad;

--C6
ALTER TABLE departamento
ADD COLUMN observaciones VARCHAR(250) NULL DEFAULT NULL;

DESCRIBE departamento;

--COMPROBAR QUE LA TABLA CIUDAD ESTÉ COMPLETA
select * from ciudad;

ALTER TABLE ciudad
ADD COLUMN poblacion INT UNSIGNED NULL DEFAULT NULL AFTER nombre,
ADD CONSTRAINT chk_ciudad_poblacion CHECK (poblacion >= 0);

--------- C7 ----------
SELECT codigo_divipola, nombre, poblacion, superficie_km2, anio_referencia
FROM ciudad
WHERE codigo_divipola IN ('05001','05088','76001','76109','76520','76834','27001','19001','52001','52356')
ORDER BY codigo_divipola;

UPDATE ciudad
SET poblacion = CASE codigo_divipola
        WHEN '05001' THEN 2500000
        WHEN '05088' THEN 550000
        WHEN '76001' THEN 2200000
        WHEN '76109' THEN 310000
        WHEN '76520' THEN 350000
        WHEN '76834' THEN 210000
        WHEN '27001' THEN 130000
        WHEN '19001' THEN 320000
        WHEN '52001' THEN 400000
        WHEN '52356' THEN 115000
    END,
    superficie_km2 = CASE codigo_divipola
        WHEN '05001' THEN 380.00
        WHEN '05088' THEN 150.00
        WHEN '76001' THEN 560.00
        WHEN '76109' THEN 6078.00
        WHEN '76520' THEN 1160.00
        WHEN '76834' THEN 910.00
        WHEN '27001' THEN 3300.00
        WHEN '19001' THEN 512.00
        WHEN '52001' THEN 1100.00
        WHEN '52356' THEN 1700.00
    END,
    anio_referencia = 2026
WHERE codigo_divipola IN ('05001','05088','76001','76109','76520','76834','27001','19001','52001','52356');

SELECT codigo_divipola, nombre, poblacion, superficie_km2, anio_referencia
FROM ciudad
WHERE codigo_divipola IN ('05001','05088','76001','76109','76520','76834','27001','19001','52001','52356')
ORDER BY codigo_divipola;

SELECT COUNT(*) AS ciudades_sin_datos
FROM ciudad
WHERE poblacion IS NULL AND superficie_km2 IS NULL;

--------- C8 ---------
SELECT COUNT(*) AS divisiones_colombia
FROM departamento d
JOIN pais p ON d.id_pais = p.id_pais
WHERE p.codigo_iso2 = 'CO';

INSERT INTO departamento (id_pais, codigo_iso3166_2, codigo_local, nombre, tipo)
VALUES (
    (SELECT id_pais FROM pais WHERE codigo_iso2 = 'CO'),
    'CO-ZPR',
    NULL,
    'Zona de Pruebas',
    'Zona experimental'
);

SELECT d.*, p.nombre AS pais
FROM departamento d
JOIN pais p ON d.id_pais = p.id_pais
WHERE d.codigo_iso3166_2 = 'CO-ZPR';

SELECT COUNT(*) AS divisiones_colombia
FROM departamento d
JOIN pais p ON d.id_pais = p.id_pais
WHERE p.codigo_iso2 = 'CO';

----------- C9 ----------
SELECT COUNT(*) AS total_ciudades FROM ciudad;

INSERT INTO ciudad (id_departamento, codigo_divipola, nombre, poblacion, superficie_km2, anio_referencia)
VALUES
    ((SELECT id_departamento FROM departamento WHERE codigo_iso3166_2 = 'CO-ZPR'), NULL, 'Puerto Laboratorio', 12000, 40.00, 2026),
    ((SELECT id_departamento FROM departamento WHERE codigo_iso3166_2 = 'CO-ZPR'), NULL, 'Villa Ensayo', 8000, 25.00, 2026);

SELECT COUNT(*) AS total_ciudades FROM ciudad;

SELECT c.id_ciudad, c.codigo_divipola, c.nombre, c.poblacion, c.superficie_km2, c.activo, c.anio_referencia,
       d.codigo_iso3166_2, d.nombre AS departamento
FROM ciudad c
JOIN departamento d ON c.id_departamento = d.id_departamento
WHERE d.codigo_iso3166_2 = 'CO-ZPR'
ORDER BY c.nombre;

---- FINALIZADO EL C1 - C9 procedemos a responder las preguntas 5 y 6 ----
-- Pregunta 5
SELECT d.id_departamento,
       d.codigo_iso3166_2,
       d.nombre AS departamento,
       p.nombre AS pais,
       COUNT(c.poblacion) AS ciudades_con_poblacion,
       SUM(c.poblacion) AS poblacion_acumulada
FROM departamento d
JOIN pais p ON d.id_pais = p.id_pais
JOIN ciudad c ON d.id_departamento = c.id_departamento
GROUP BY d.id_departamento, d.codigo_iso3166_2, d.nombre, p.nombre
HAVING SUM(c.poblacion) > 1000000
ORDER BY poblacion_acumulada DESC;

-- Pregunta 6
SELECT co.id_continente,
       co.nombre AS continente,
       COUNT(DISTINCT p.id_pais) AS cantidad_paises_territorios,
       COUNT(DISTINCT CASE WHEN d.id_departamento IS NULL THEN p.id_pais END) AS sin_divisiones_administrativas,
       ROUND(
           COUNT(DISTINCT CASE WHEN d.id_departamento IS NULL THEN p.id_pais END) * 100.0
           / NULLIF(COUNT(DISTINCT p.id_pais), 0),
           2
       ) AS porcentaje_sin_divisiones
FROM continente co
LEFT JOIN pais p ON co.id_continente = p.id_continente
LEFT JOIN departamento d ON p.id_pais = d.id_pais
GROUP BY co.id_continente, co.nombre
ORDER BY porcentaje_sin_divisiones DESC, co.nombre ASC;

----- Pregunta 7 -----
SELECT c.id_ciudad, c.codigo_divipola, c.nombre, c.poblacion, c.superficie_km2, c.anio_referencia
FROM ciudad c
JOIN departamento d ON c.id_departamento = d.id_departamento
WHERE d.codigo_iso3166_2 = 'CO-VAC'
ORDER BY c.nombre;

-- Pregunta 7 - Actualizacion año de referencia a 2027
UPDATE ciudad c
JOIN departamento d ON c.id_departamento = d.id_departamento
SET c.anio_referencia = 2027
WHERE d.codigo_iso3166_2 = 'CO-VAC'
  AND c.poblacion IS NOT NULL
  AND c.superficie_km2 IS NOT NULL;

-- Pregunta 7 - Comprobación 
SELECT c.id_ciudad, c.codigo_divipola, c.nombre, c.poblacion, c.superficie_km2, c.anio_referencia
FROM ciudad c
JOIN departamento d ON c.id_departamento = d.id_departamento
WHERE d.codigo_iso3166_2 = 'CO-VAC'
ORDER BY c.nombre;

-- Pregunta 8 - Paso 1: crear copia desechable de la base de datos
DROP DATABASE IF EXISTS geografia_copia;
CREATE DATABASE geografia_copia CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE geografia_copia;

CREATE TABLE continente LIKE geografia.continente;
INSERT INTO continente SELECT * FROM geografia.continente;

CREATE TABLE pais LIKE geografia.pais;
ALTER TABLE pais ADD CONSTRAINT fk_copia_pais_continente FOREIGN KEY (id_continente) REFERENCES continente(id_continente);
INSERT INTO pais SELECT * FROM geografia.pais;

CREATE TABLE departamento LIKE geografia.departamento;
ALTER TABLE departamento ADD CONSTRAINT fk_copia_depto_pais FOREIGN KEY (id_pais) REFERENCES pais(id_pais);
INSERT INTO departamento SELECT * FROM geografia.departamento;

CREATE TABLE ciudad LIKE geografia.ciudad;
ALTER TABLE ciudad ADD CONSTRAINT fk_copia_ciudad_depto FOREIGN KEY (id_departamento) REFERENCES departamento(id_departamento);
INSERT INTO ciudad SELECT * FROM geografia.ciudad;

-- Pregunta 8 - Paso 2: Comprobación ANTES 
SELECT p.codigo_iso2, p.nombre AS pais, COUNT(d.id_departamento) AS total_divisiones
FROM pais p
LEFT JOIN departamento d ON p.id_pais = d.id_pais
WHERE p.codigo_iso2 IN ('CO', 'EC', 'PE')
GROUP BY p.codigo_iso2, p.nombre
ORDER BY p.nombre;

-- Pregunta 8 - Paso 3: Retirar divisiones de Ecuador sin ciudades asociadas
DELETE d
FROM departamento d
JOIN pais p ON d.id_pais = p.id_pais
LEFT JOIN ciudad c ON d.id_departamento = c.id_departamento
WHERE p.codigo_iso2 = 'EC'
  AND c.id_ciudad IS NULL;

-- Pregunta 8 - Paso 4: Comprobación DESPUÉS 
SELECT p.codigo_iso2, p.nombre AS pais, COUNT(d.id_departamento) AS total_divisiones
FROM pais p
LEFT JOIN departamento d ON p.id_pais = d.id_pais
WHERE p.codigo_iso2 IN ('CO', 'EC', 'PE')
GROUP BY p.codigo_iso2, p.nombre
ORDER BY p.nombre;

-- Pregunta 8 - Paso 5: Restaurar la copia desechable a su estado anterior
INSERT INTO departamento
SELECT d.*
FROM geografia.departamento d
JOIN geografia.pais p ON d.id_pais = p.id_pais
WHERE p.codigo_iso2 = 'EC';

-- Comprobación de restauración 
SELECT p.codigo_iso2, p.nombre AS pais, COUNT(d.id_departamento) AS total_divisiones
FROM pais p
LEFT JOIN departamento d ON p.id_pais = d.id_pais
WHERE p.codigo_iso2 IN ('CO', 'EC', 'PE')
GROUP BY p.codigo_iso2, p.nombre
ORDER BY p.nombre;

USE geografia;