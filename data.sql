-- ============================================
-- 1. ELIMINAR SI EXISTE (limpia todo)
-- ============================================
DROP TABLE IF EXISTS no_conformidades;
DROP TABLE IF EXISTS inspecciones_calidad;
DROP TABLE IF EXISTS ordenes_produccion;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS empleados;
DROP VIEW IF EXISTS vista_produccion_diaria;
DROP VIEW IF EXISTS vista_reporte_calidad;

-- ============================================
-- 2. CREAR TABLAS (ESQUEMA)
-- ============================================
CREATE TABLE empleados (
    id_empleado INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    puesto TEXT NOT NULL,
    departamento TEXT NOT NULL,
    fecha_ingreso DATE NOT NULL
);

CREATE TABLE productos (
    id_producto INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre_producto TEXT NOT NULL,
    categoria TEXT NOT NULL,
    lote TEXT NOT NULL
);

CREATE TABLE ordenes_produccion (
    id_orden INTEGER PRIMARY KEY AUTOINCREMENT,
    id_producto INTEGER NOT NULL,
    fecha_produccion DATE NOT NULL,
    cantidad_producida INTEGER NOT NULL,
    turno TEXT NOT NULL,
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

CREATE TABLE inspecciones_calidad (
    id_inspeccion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_orden INTEGER NOT NULL,
    id_empleado INTEGER NOT NULL,
    fecha_inspeccion DATE NOT NULL,
    resultado TEXT NOT NULL CHECK (resultado IN ('Aprobado', 'Rechazado')),
    FOREIGN KEY (id_orden) REFERENCES ordenes_produccion(id_orden),
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado)
);

CREATE TABLE no_conformidades (
    id_nc INTEGER PRIMARY KEY AUTOINCREMENT,
    id_inspeccion INTEGER NOT NULL,
    descripcion TEXT NOT NULL,
    severidad TEXT NOT NULL CHECK (severidad IN ('Baja', 'Media', 'Alta')),
    fecha_reporte DATE NOT NULL,
    FOREIGN KEY (id_inspeccion) REFERENCES inspecciones_calidad(id_inspeccion)
);

-- ============================================
-- 3. INSERTAR DATOS
-- ============================================
-- Empleados
INSERT INTO empleados (nombre, puesto, departamento, fecha_ingreso) VALUES
('Manuel Navidad', 'Tecnico de Calidad', 'Calidad', '2015-06-01'),
('Ana Lopez', 'Inspector de Calidad', 'Calidad', '2018-03-15'),
('Carlos Mendez', 'Supervisor', 'Produccion', '2016-09-20'),
('Maria Rodriguez', 'Analista de Calidad', 'Calidad', '2019-11-10'),
('Pedro Sanchez', 'Operario', 'Produccion', '2020-01-15');

-- Productos
INSERT INTO productos (nombre_producto, categoria, lote) VALUES
('Cateter X1', 'Implante', 'L001-2025'),
('Sensor Cardiaco', 'Electronico', 'L002-2025'),
('Valvula Aortica', 'Implante', 'L003-2025'),
('Monitor Vital', 'Electronico', 'L004-2025'),
('Jeringa Esteril', 'Consumible', 'L005-2025');

-- Órdenes de Producción
INSERT INTO ordenes_produccion (id_producto, fecha_produccion, cantidad_producida, turno) VALUES
(1, '2025-01-10', 500, 'Dia'),
(1, '2025-01-12', 450, 'Noche'),
(2, '2025-01-11', 300, 'Dia'),
(2, '2025-01-13', 350, 'Noche'),
(3, '2025-01-14', 200, 'Dia'),
(4, '2025-01-15', 150, 'Noche'),
(5, '2025-01-16', 1000, 'Dia');

-- Inspecciones de Calidad
INSERT INTO inspecciones_calidad (id_orden, id_empleado, fecha_inspeccion, resultado) VALUES
(1, 1, '2025-01-10', 'Aprobado'),
(2, 2, '2025-01-12', 'Rechazado'),
(3, 3, '2025-01-11', 'Aprobado'),
(4, 1, '2025-01-13', 'Aprobado'),
(5, 2, '2025-01-14', 'Rechazado'),
(6, 4, '2025-01-15', 'Aprobado'),
(7, 5, '2025-01-16', 'Aprobado');

-- No Conformidades
INSERT INTO no_conformidades (id_inspeccion, descripcion, severidad, fecha_reporte) VALUES
(2, 'Falla en soldadura de conexiones', 'Alta', '2025-01-12'),
(5, 'Embalaje defectuoso - sellado incompleto', 'Media', '2025-01-14'),
(2, 'Componente electrónico fuera de especificación', 'Alta', '2025-01-12');

-- ============================================
-- 4. CREAR ÍNDICES (mejoran rendimiento)
-- ============================================
CREATE INDEX idx_fecha_produccion ON ordenes_produccion(fecha_produccion);
CREATE INDEX idx_resultado ON inspecciones_calidad(resultado);
CREATE INDEX idx_severidad ON no_conformidades(severidad);
CREATE INDEX idx_fecha_ingreso ON empleados(fecha_ingreso);

-- ============================================
-- 5. CREAR VISTAS (consultas guardadas)
-- ============================================
CREATE VIEW vista_produccion_diaria AS
SELECT 
    o.fecha_produccion,
    p.nombre_producto,
    p.categoria,
    SUM(o.cantidad_producida) AS total_producido,
    o.turno,
    COUNT(*) AS numero_lotes
FROM ordenes_produccion o
JOIN productos p ON o.id_producto = p.id_producto
GROUP BY o.fecha_produccion, p.nombre_producto, o.turno;

CREATE VIEW vista_reporte_calidad AS
SELECT 
    i.fecha_inspeccion,
    e.nombre AS inspector,
    e.puesto,
    p.nombre_producto,
    p.categoria,
    i.resultado,
    COALESCE(n.severidad, 'Sin NC') AS severidad,
    COALESCE(n.descripcion, 'Sin observaciones') AS descripcion_nc
FROM inspecciones_calidad i
JOIN empleados e ON i.id_empleado = e.id_empleado
JOIN ordenes_produccion o ON i.id_orden = o.id_orden
JOIN productos p ON o.id_producto = p.id_producto
LEFT JOIN no_conformidades n ON i.id_inspeccion = n.id_inspeccion;

-- Verificación completa del sistema
SELECT '=== RESUMEN DEL SISTEMA ===' as seccion;

SELECT 
    'Empleados' as tabla,
    COUNT(*) as registros,
    GROUP_CONCAT(nombre, ', ') AS ejemplo
FROM empleados
UNION ALL
SELECT 'Productos', COUNT(*), GROUP_CONCAT(nombre_producto, ', ') FROM productos
UNION ALL
SELECT 'Órdenes Producción', COUNT(*), '' FROM ordenes_produccion
UNION ALL
SELECT 'Inspecciones', COUNT(*), GROUP_CONCAT(resultado, ', ') FROM inspecciones_calidad
UNION ALL
SELECT 'No Conformidades', COUNT(*), GROUP_CONCAT(severidad, ', ') FROM no_conformidades;