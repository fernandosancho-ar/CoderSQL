-- =====================================================================
-- Proyecto Retail - Pre-entrega 2
-- Esquema base: clientes, productos y ventas
-- Motor: PostgreSQL
-- =====================================================================
-- Antes de ejecutar este script, crear la base y conectarse a ella:
--     CREATE DATABASE retail_project;
-- (En pgAdmin/DBeaver: crear la base, abrir el Query Tool sobre
--  retail_project y ejecutar este archivo completo.)
-- =====================================================================


-- ---------------------------------------------------------------------
-- 0. Limpieza (permite ejecutar el script más de una vez)
--    Se borra primero ventas porque depende de las otras dos tablas.
-- ---------------------------------------------------------------------
DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS clientes;


-- =====================================================================
-- DDL - ESTRUCTURA DE TABLAS
-- =====================================================================

-- 1. CLIENTES ----------------------------------------------------------
CREATE TABLE clientes (
    id_cliente      SERIAL        PRIMARY KEY,
    nombre          VARCHAR(100)  NOT NULL,
    apellido        VARCHAR(100)  NOT NULL,
    email           VARCHAR(150)  NOT NULL UNIQUE,
    edad            INTEGER       NOT NULL,
    fecha_alta      DATE          NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT chk_clientes_edad CHECK (edad >= 18)
);

-- 2. PRODUCTOS ---------------------------------------------------------
CREATE TABLE productos (
    id_producto     SERIAL         PRIMARY KEY,
    nombre          VARCHAR(100)   NOT NULL,
    categoria       VARCHAR(50)    NOT NULL,
    precio          DECIMAL(10,2)  NOT NULL,
    stock           INTEGER        NOT NULL DEFAULT 0,
    CONSTRAINT chk_productos_precio CHECK (precio > 0),
    CONSTRAINT chk_productos_stock  CHECK (stock >= 0)
);

-- 3. VENTAS (se crea última: depende de clientes y productos) ----------
CREATE TABLE ventas (
    id_venta         SERIAL         PRIMARY KEY,
    id_cliente       INTEGER        NOT NULL,
    id_producto      INTEGER        NOT NULL,
    cantidad         INTEGER        NOT NULL,
    precio_unitario  DECIMAL(10,2)  NOT NULL,
    fecha_venta      TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_ventas_cantidad        CHECK (cantidad > 0),
    CONSTRAINT chk_ventas_precio_unitario CHECK (precio_unitario > 0),
    CONSTRAINT fk_ventas_cliente
        FOREIGN KEY (id_cliente)  REFERENCES clientes (id_cliente)
        ON DELETE RESTRICT,
    CONSTRAINT fk_ventas_producto
        FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
        ON DELETE RESTRICT
);


-- =====================================================================
-- DML - CARGA INICIAL (transacción explícita)
-- Si cualquier INSERT falla, no se guarda nada: la carga es "todo o nada".
-- =====================================================================
BEGIN;

INSERT INTO clientes (nombre, apellido, email, edad, fecha_alta) VALUES
    ('Lucía', 'Fernández', 'lucia.fernandez@mail.com', 25, '2025-11-24'),
    ('Martín', 'Gómez', 'martin.gomez@mail.com', 50, '2026-06-09'),
    ('Sofía', 'Ramírez', 'sofia.ramirez@mail.com', 59, '2025-04-16'),
    ('Diego', 'Torres', 'diego.torres@mail.com', 32, '2026-03-07'),
    ('Valentina', 'Castro', 'valentina.castro@mail.com', 68, '2026-05-18'),
    ('Joaquín', 'López', 'joaquin.lopez@mail.com', 66, '2026-03-28'),
    ('Camila', 'Martínez', 'camila.martinez@mail.com', 33, '2025-01-03'),
    ('Tomás', 'Díaz', 'tomas.diaz@mail.com', 57, '2025-03-24'),
    ('Florencia', 'Sosa', 'florencia.sosa@mail.com', 25, '2025-10-22'),
    ('Nicolás', 'Romero', 'nicolas.romero@mail.com', 70, '2025-04-11'),
    ('Agustina', 'Álvarez', 'agustina.alvarez@mail.com', 46, '2025-01-12'),
    ('Federico', 'Benítez', 'federico.benitez@mail.com', 70, '2026-05-18'),
    ('Julieta', 'Acosta', 'julieta.acosta@mail.com', 61, '2025-11-18'),
    ('Matías', 'Medina', 'matias.medina@mail.com', 31, '2026-02-11'),
    ('Micaela', 'Herrera', 'micaela.herrera@mail.com', 34, '2025-12-23'),
    ('Santiago', 'Suárez', 'santiago.suarez@mail.com', 40, '2026-01-21'),
    ('Carolina', 'Molina', 'carolina.molina@mail.com', 65, '2026-06-10'),
    ('Facundo', 'Rojas', 'facundo.rojas@mail.com', 58, '2025-03-20'),
    ('Paula', 'Ortiz', 'paula.ortiz@mail.com', 64, '2025-12-15'),
    ('Gonzalo', 'Silva', 'gonzalo.silva@mail.com', 23, '2025-10-27'),
    ('Romina', 'Núñez', 'romina.nunez@mail.com', 36, '2026-04-14'),
    ('Ignacio', 'Luna', 'ignacio.luna@mail.com', 27, '2025-11-13'),
    ('Brenda', 'Juárez', 'brenda.juarez@mail.com', 19, '2026-01-13'),
    ('Leandro', 'Cabrera', 'leandro.cabrera@mail.com', 41, '2026-04-18'),
    ('Daniela', 'Ríos', 'daniela.rios@mail.com', 45, '2025-04-03'),
    ('Emiliano', 'Morales', 'emiliano.morales@mail.com', 43, '2026-05-26'),
    ('Rocío', 'Godoy', 'rocio.godoy@mail.com', 25, '2026-03-12'),
    ('Pablo', 'Vega', 'pablo.vega@mail.com', 50, '2026-05-18'),
    ('Mariana', 'Peralta', 'mariana.peralta@mail.com', 43, '2026-06-22'),
    ('Hernán', 'Ferreyra', 'hernan.ferreyra@mail.com', 34, '2026-03-07');

INSERT INTO productos (nombre, categoria, precio, stock) VALUES
    ('Notebook 15"', 'Electrónica', 950000.00, 10),
    ('Notebook 14" ultraliviana', 'Electrónica', 1250000.00, 6),
    ('Auriculares Bluetooth', 'Electrónica', 45000.00, 50),
    ('Smartwatch', 'Electrónica', 120000.00, 20),
    ('Tablet 10"', 'Electrónica', 380000.00, 15),
    ('Monitor 24"', 'Electrónica', 185000.00, 18),
    ('Teclado mecánico', 'Electrónica', 65000.00, 30),
    ('Mouse inalámbrico', 'Electrónica', 15000.00, 80),
    ('Parlante portátil', 'Electrónica', 55000.00, 25),
    ('Disco SSD 1 TB', 'Electrónica', 89000.00, 35),
    ('Silla de oficina', 'Muebles', 180000.00, 8),
    ('Escritorio de madera', 'Muebles', 230000.00, 5),
    ('Biblioteca 5 estantes', 'Muebles', 145000.00, 7),
    ('Mesa ratona', 'Muebles', 95000.00, 9),
    ('Sillón 2 cuerpos', 'Muebles', 420000.00, 3),
    ('Cajonera con ruedas', 'Muebles', 78000.00, 12),
    ('Lámpara LED', 'Hogar', 18000.00, 40),
    ('Juego de sábanas 2 plazas', 'Hogar', 35000.00, 30),
    ('Set de ollas x5', 'Hogar', 98000.00, 14),
    ('Cafetera de filtro', 'Hogar', 42000.00, 20),
    ('Pava eléctrica', 'Hogar', 28000.00, 35),
    ('Toallas x4', 'Hogar', 22000.00, 45),
    ('Licuadora', 'Hogar', 52000.00, 16),
    ('Aspiradora', 'Hogar', 135000.00, 9),
    ('Remera algodón', 'Indumentaria', 12000.00, 120),
    ('Jean clásico', 'Indumentaria', 38000.00, 60),
    ('Campera rompeviento', 'Indumentaria', 72000.00, 25),
    ('Zapatillas urbanas', 'Indumentaria', 95000.00, 40),
    ('Buzo con capucha', 'Indumentaria', 45000.00, 50),
    ('Gorra', 'Indumentaria', 9500.00, 70),
    ('Pelota de fútbol', 'Deportes', 28000.00, 40),
    ('Mancuernas 5 kg (par)', 'Deportes', 36000.00, 22),
    ('Colchoneta de yoga', 'Deportes', 19000.00, 30),
    ('Bicicleta rodado 29', 'Deportes', 650000.00, 4),
    ('Botella térmica', 'Deportes', 16000.00, 55),
    ('Raqueta de pádel', 'Deportes', 110000.00, 12),
    ('Novela best seller', 'Librería', 21000.00, 60),
    ('Cuaderno A4 x3', 'Librería', 8500.00, 150),
    ('Set de lapiceras x10', 'Librería', 6000.00, 200),
    ('Agenda 2027', 'Librería', 14000.00, 80);

INSERT INTO ventas (id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
    (25, 21, 1, 28000.00, '2026-01-07 19:15:00'),
    (30, 2, 1, 1250000.00, '2026-01-15 17:45:00'),
    (7, 12, 1, 230000.00, '2026-01-25 19:50:00'),
    (4, 25, 1, 12000.00, '2026-01-28 14:30:00'),
    (13, 19, 1, 98000.00, '2026-01-31 20:40:00'),
    (20, 33, 1, 19000.00, '2026-02-14 15:10:00'),
    (30, 1, 1, 950000.00, '2026-02-18 09:45:00'),
    (8, 1, 1, 950000.00, '2026-02-18 16:30:00'),
    (5, 7, 1, 65000.00, '2026-02-20 15:10:00'),
    (6, 40, 1, 14000.00, '2026-03-03 09:10:00'),
    (29, 15, 1, 420000.00, '2026-03-05 19:45:00'),
    (16, 2, 1, 1250000.00, '2026-03-09 19:50:00'),
    (7, 34, 1, 650000.00, '2026-03-13 11:10:00'),
    (15, 37, 2, 21000.00, '2026-03-30 11:50:00'),
    (26, 3, 3, 45000.00, '2026-03-31 10:20:00'),
    (5, 38, 1, 8500.00, '2026-04-03 17:00:00'),
    (14, 35, 3, 16000.00, '2026-04-05 09:30:00'),
    (13, 10, 2, 89000.00, '2026-04-12 15:00:00'),
    (30, 32, 1, 36000.00, '2026-04-14 13:45:00'),
    (26, 26, 2, 38000.00, '2026-04-15 13:20:00'),
    (8, 27, 3, 72000.00, '2026-04-24 11:10:00'),
    (16, 4, 1, 120000.00, '2026-04-25 19:50:00'),
    (23, 9, 2, 55000.00, '2026-04-26 16:10:00'),
    (13, 17, 1, 18000.00, '2026-04-28 09:00:00'),
    (10, 21, 1, 28000.00, '2026-05-15 13:05:00'),
    (12, 35, 3, 16000.00, '2026-05-17 11:05:00'),
    (27, 31, 1, 28000.00, '2026-05-18 16:30:00'),
    (19, 19, 2, 98000.00, '2026-05-19 19:50:00'),
    (17, 34, 1, 650000.00, '2026-05-22 10:15:00'),
    (7, 8, 2, 15000.00, '2026-05-25 17:15:00'),
    (29, 2, 1, 1250000.00, '2026-05-26 20:30:00'),
    (15, 32, 2, 36000.00, '2026-05-29 16:10:00'),
    (17, 23, 2, 52000.00, '2026-06-05 09:40:00'),
    (30, 9, 2, 55000.00, '2026-06-07 17:40:00'),
    (4, 16, 1, 78000.00, '2026-06-09 10:05:00'),
    (21, 7, 2, 65000.00, '2026-06-11 13:05:00'),
    (5, 1, 1, 950000.00, '2026-06-11 19:45:00'),
    (11, 20, 2, 42000.00, '2026-06-17 10:45:00'),
    (7, 28, 2, 95000.00, '2026-06-23 16:15:00'),
    (21, 33, 1, 19000.00, '2026-06-25 19:50:00'),
    (13, 20, 1, 42000.00, '2026-06-27 11:20:00'),
    (28, 11, 1, 180000.00, '2026-07-01 17:50:00'),
    (29, 1, 1, 950000.00, '2026-07-02 17:40:00'),
    (4, 4, 1, 120000.00, '2026-07-03 20:10:00'),
    (28, 13, 1, 145000.00, '2026-07-12 14:45:00'),
    (14, 8, 3, 15000.00, '2026-07-12 17:20:00'),
    (19, 3, 2, 45000.00, '2026-07-15 17:50:00'),
    (28, 10, 3, 89000.00, '2026-07-25 20:30:00'),
    (4, 13, 1, 145000.00, '2026-07-31 11:45:00'),
    (7, 11, 1, 180000.00, '2026-07-31 11:45:00'),
    (1, 27, 1, 72000.00, '2026-08-02 09:00:00'),
    (19, 9, 1, 55000.00, '2026-08-02 15:40:00'),
    (9, 35, 2, 16000.00, '2026-08-03 13:30:00'),
    (10, 8, 1, 15000.00, '2026-08-03 14:00:00'),
    (15, 33, 2, 19000.00, '2026-08-12 17:00:00'),
    (23, 33, 1, 19000.00, '2026-08-21 11:40:00'),
    (30, 4, 1, 120000.00, '2026-08-21 19:15:00'),
    (27, 19, 1, 98000.00, '2026-08-24 10:45:00'),
    (23, 40, 2, 14000.00, '2026-08-30 11:45:00'),
    (21, 30, 2, 9500.00, '2026-09-01 19:20:00'),
    (11, 34, 1, 650000.00, '2026-09-05 16:05:00'),
    (13, 20, 2, 42000.00, '2026-09-15 20:45:00'),
    (26, 11, 1, 180000.00, '2026-09-19 10:05:00'),
    (19, 31, 2, 28000.00, '2026-09-24 09:15:00'),
    (25, 9, 1, 55000.00, '2026-09-26 19:05:00'),
    (13, 18, 2, 35000.00, '2026-10-01 15:05:00'),
    (29, 2, 1, 1250000.00, '2026-10-02 12:20:00'),
    (18, 2, 1, 1250000.00, '2026-10-06 19:50:00'),
    (4, 40, 1, 14000.00, '2026-10-08 13:30:00'),
    (22, 31, 3, 28000.00, '2026-10-08 13:50:00'),
    (5, 25, 1, 12000.00, '2026-10-09 13:20:00'),
    (22, 5, 1, 380000.00, '2026-10-09 15:00:00'),
    (18, 22, 1, 22000.00, '2026-10-16 09:05:00'),
    (26, 15, 1, 420000.00, '2026-10-16 13:30:00'),
    (22, 36, 1, 110000.00, '2026-10-24 14:30:00'),
    (1, 3, 1, 45000.00, '2026-11-03 16:50:00'),
    (30, 26, 1, 38000.00, '2026-11-09 12:45:00'),
    (19, 35, 1, 16000.00, '2026-11-10 12:15:00'),
    (25, 30, 2, 9500.00, '2026-11-18 19:00:00'),
    -- Venta de prueba (id 80): se elimina más abajo con el DELETE
    (1, 3, 1, 45000.00, '2026-11-30 12:00:00');

COMMIT;


-- =====================================================================
-- DML - MANTENIMIENTO
-- =====================================================================

-- UPDATE masivo: aumento del 10% en todos los productos de Electrónica.
-- Primero se verifica qué filas se van a modificar:
SELECT id_producto, nombre, precio
FROM productos
WHERE categoria = 'Electrónica';

UPDATE productos
SET precio = ROUND(precio * 1.10, 2)
WHERE categoria = 'Electrónica';

-- DELETE de la venta de prueba (id 80).
-- Primero se verifica que sea la fila correcta:
SELECT * FROM ventas WHERE id_venta = 80;

DELETE FROM ventas
WHERE id_venta = 80;


-- =====================================================================
-- VERIFICACIÓN FINAL
-- =====================================================================
SELECT 'clientes'  AS tabla, COUNT(*) AS registros FROM clientes
UNION ALL
SELECT 'productos', COUNT(*) FROM productos
UNION ALL
SELECT 'ventas',    COUNT(*) FROM ventas;
-- Resultado esperado: clientes 30, productos 40, ventas 79