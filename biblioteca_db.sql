CREATE TABLE libros (
    codigo VARCHAR(5) PRIMARY KEY,
    titulo VARCHAR(50) NOT NULL,
    paginas INT NOT NULL
);

SELECT * FROM libros;

CREATE TABLE autores (
    id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    pais VARCHAR(30) NOT NULL
);

SELECT * FROM autores;

CREATE TABLE libro_autor(
    la_libro_codigo_fk VARCHAR(5) NOT NULL,
    la_autor_id_fk INT NOT NULL,
    anio_publicacion INT NOT NULL,

    CONSTRAINT pk_libro_autor PRIMARY KEY (la_libro_codigo_fk, la_autor_id_fk),
    CONSTRAINT fk_libro FOREIGN KEY (la_libro_codigo_fk) REFERENCES libros(codigo),
    CONSTRAINT fk_autor FOREIGN KEY (la_autor_id_fk) REFERENCES autores(id)
);

SELECT * FROM libro_autor;

-- Insertar libros

INSERT INTO libros (codigo, titulo, paginas)
VALUES
('L001', 'Base de Datos', 250),
('L002', 'Programacion Java', 320),
('L003', 'Desarrollo Web', 280),
('L004', 'Inteligencia Artificial', 400);

SELECT * FROM libros;


-- Insertar autores

INSERT INTO autores (id, nombre, pais)
VALUES
(1, 'Carlos Perez', 'Ecuador'),
(2, 'Ana Gomez', 'Colombia'),
(3, 'Luis Martinez', 'Mexico');

SELECT * FROM autores;

-- Insertar relaciones entre libros y autores

INSERT INTO libro_autor (la_libro_codigo_fk, la_autor_id_fk, anio_publicacion)
VALUES
('L001', 1, 2019),
('L002', 1, 2021),
('L003', 2, 2022),
('L004', 3, 2023),
('L001', 2, 2020);

SELECT * FROM libro_autor;

-- Consulta 1

SELECT l.titulo, a.nombre, a.pais, la.anio_publicacion FROM libros l
INNER JOIN libro_autor la ON l.codigo = la.la_libro_codigo_fk
INNER JOIN autores a ON a.id = la.la_autor_id_fk;

-- Consulta 2 Mostrar únicamente libros publicados después del año 2020

SELECT l.titulo,  a.nombre, la.anio_publicacion FROM libros l
INNER JOIN libro_autor la ON l.codigo = la.la_libro_codigo_fk
INNER JOIN autores a ON a.id = la.la_autor_id_fk
WHERE la.anio_publicacion > 2020;

-- Consulta 3 Mostrar únicamente autores de un país específico usando WHERE

SELECT l.titulo, a.nombre, la.anio_publicacion FROM libros l
INNER JOIN libro_autor la ON l.codigo = la.la_libro_codigo_fk
INNER JOIN autores a ON a.id = la.la_autor_id_fk
WHERE a.pais = 'Ecuador';

-- Consulta 4 Ordenar los libros por año de publicación descendente

SELECT l.titulo, a.nombre, la.anio_publicacion FROM libros l
INNER JOIN libro_autor la ON l.codigo = la.la_libro_codigo_fk
INNER JOIN autores a ON a.id = la.la_autor_id_fk
ORDER BY la.anio_publicacion DESC, a.nombre ASC;

-- Consulta 5 Contar cuántos libros tiene cada autor utilizando:

SELECT a.nombre, COUNT(*) AS cantidad_libro FROM autores a
INNER JOIN libro_autor la ON a.id = la.la_autor_id_fk
GROUP BY a.nombre;

-- PARTE 6 Modificación de tabla
-- Agregar columna precio

ALTER TABLE libros ADD COLUMN precio DOUBLE PRECISION;

-- Actualizar precios

UPDATE libros
SET precio = 18.50
WHERE codigo = 'L001';

UPDATE libros
SET precio = 25.99
WHERE codigo = 'L002';

UPDATE libros
SET precio = 14.75
WHERE codigo = 'L003';

UPDATE libros
SET precio = 32.00
WHERE codigo = 'L004';

SELECT titulo, precio
FROM libros;

-- Buscar publicaciones entre años

SELECT * FROM libro_autor
WHERE anio_publicacion
BETWEEN 2020 AND 2023;

-- Buscar los que NO están

SELECT * FROM libros
WHERE codigo NOT IN ('L001', 'L003');

-- Crear tabla editoriales

CREATE TABLE editoriales(
    id INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    pais VARCHAR(50) NOT NULL,
    ciudad VARCHAR(50) NOT NULL

);

-- Insertar editoriales

INSERT INTO editoriales (id, nombre, pais, ciudad)
VALUES
(1, 'NovaBooks', 'Argentina', 'Buenos Aires'),
(2, 'Andes Editorial', 'Chile', 'Santiago'),
(3, 'Pacifico Press', 'Peru', 'Lima');

-- Ver IDs de editoriales
SELECT id FROM editoriales;

