SISTEMA DE GESTIÓN DE CALIDAD - INDUSTRIA MÉDICA
Base de datos relacional para control de producción y calidad

 🎯DESCRIPCIÓN DEL PROYECTO
Sistema completo de base de datos diseñado para la gestión de calidad en la industria médica. Este proyecto simula un entorno real de fabricación de dispositivos médicos, implementando:

✅ Control de producción por turnos y productos

✅ Sistema de inspecciones con resultados binarios

✅ Registro de no conformidades clasificadas por severidad

✅ Reportes automáticos mediante vistas SQL

✅ Análisis de métricas de calidad y productividad

Objetivo Principal: Demostrar habilidades avanzadas en diseño de bases de datos relacionales, consultas SQL complejas y gestión de datos del mundo real.

🗄️ MODELO DE DATOS
Diagrama Relacional
text
┌─────────────┐       ┌────────────────────┐       ┌──────────────────┐
│  EMPLEADOS  │◄──────┤ INSPECCIONES_CALIDAD ├──────►│ NO_CONFORMIDADES │
└─────────────┘       └────────────────────┘       └──────────────────┘
       ▲                        ▲
       │                        │
┌─────────────┐       ┌────────────────────┐
│  PRODUCTOS  │◄──────┤ ORDENES_PRODUCCION │
└─────────────┘       └────────────────────┘

Descripción de Tablas

| Tabla | Descripción | Campos Principales | Registros |
|-------|-------------|-------------------|-----------|
| empleados | Personal de calidad y producción | `id_empleado`, `nombre`, `puesto`, `departamento` | 5 |
| productos | Dispositivos médicos fabricados | `id_producto`, `nombre_producto`, `categoria`, `lote` | 5 |
| ordenes_produccion | Órdenes de fabricación | `id_orden`, `id_producto`, `cantidad_producida`, `turno` | 7 |
| inspecciones_calidad | Resultados de inspección | `id_inspeccion`, `resultado`, `fecha_inspeccion` | 7 |
| no_conformidades | Problemas de calidad | `id_nc`, `descripcion`, `severidad`, `fecha_reporte` | 3 |


Relaciones Clave
Un empleado realiza múltiples inspecciones

Una inspección puede generar múltiples no conformidades

Un producto tiene múltiples órdenes de producción

Una orden de producción tiene una inspección asociada

🛠️ TECNOLOGÍAS UTILIZADAS
Tecnología	Versión	Uso en el Proyecto
SQLite	3.x	Motor de base de datos principal
DB Browser for SQLite	3.12.2	Administración y consultas visuales
SQL	ANSI	Lenguaje de consulta y manipulación
Git	2.x	Control de versiones
Markdown	-	Documentación del proyecto
Características SQL Implementadas
DDL: CREATE TABLE, CREATE INDEX, CREATE VIEW, DROP TABLE

DML: INSERT, UPDATE, DELETE, TRANSACTION

DQL: SELECT con JOIN, GROUP BY, HAVING, funciones agregadas

Restricciones: PRIMARY KEY, FOREIGN KEY, CHECK, NOT NULL

Optimización: Índices, Vistas, Consultas parametrizadas

🚀 INSTALACIÓN Y USO
Requisitos Previos
DB Browser for SQLite instalado

Git (opcional, para control de versiones)

Pasos de Instalación
text
# 1. Clonar el repositorio (o descargar manualmente)
git clone https://github.com/Navidad-Manuel/quality-management-system.git

# 2. Navegar al directorio del proyecto
cd quality-management-system

# 3. Abrir la base de datos en DB Browser
#    - File → Open Database
#    - Seleccionar: quality_management.db
Métodos de Ejecución
Opción 1: Usar base de datos pre-cargada
Abrir directamente quality_management.db

Explorar datos en Browse Data

Ejecutar consultas en Execute SQL

Opción 2: Recrear desde scripts SQL
sql
-- 1. Ejecutar schema.sql (crea estructura)
-- 2. Ejecutar data.sql (carga datos)
-- 3. Ejecutar queries.sql (consultas de ejemplo)
Opción 3: Línea de comandos SQLite
text
sqlite3 quality_management.db
.read schema.sql
.read data.sql
📁 ESTRUCTURA DE ARCHIVOS
text
quality_management_project/
│
├── 📄 README.md                    # Documentación principal (este archivo)
├── 📄 LICENSE                      # Licencia del proyecto
│
├── 📄 schema.sql                   # Esquema completo de la BD
│   ├── CREATE TABLE (5 tablas)
│   ├── CREATE INDEX (4 índices)
│   └── CREATE VIEW (2 vistas)
│
├── 📄 data.sql                     # Datos de ejemplo
│   ├── 5 empleados realistas
│   ├── 5 productos médicos
│   ├── 7 órdenes de producción
│   ├── 7 inspecciones de calidad
│   └── 3 no conformidades
│
├── 📄 queries.sql                  # 12 consultas de análisis
│   ├── Consultas básicas
│   ├── Consultas de producción
│   ├── Consultas de calidad
│   └── Consultas avanzadas
│
├── 📁 quality_management.db        # Base de datos completa
├── 📁 test.db                      # Base de datos de pruebas
│
└── 📁 docs/                        # Documentación adicional
    ├── diagrama_relacional.png     # Diagrama de relaciones
    └── especificaciones_tecnicas.md # Especificaciones técnicas
📊 CONSULTAS PRINCIPALES
1. Producción Total por Producto
sql
SELECT 
    p.nombre_producto,
    p.categoria,
    SUM(o.cantidad_producida) AS total_producido,
    COUNT(o.id_orden) AS numero_lotes
FROM ordenes_produccion o
JOIN productos p ON o.id_producto = p.id_producto
GROUP BY p.nombre_producto
ORDER BY total_producido DESC;
Resultado Esperado:

Producto	Categoría	Total Producido	Lotes
Cateter X1	Implante	950	2
Sensor Cardiaco	Electrónico	650	2
Jeringa Esteril	Consumible	1000	1
2. Tasa de Rechazo por Producto
sql
SELECT 
    p.nombre_producto,
    COUNT(i.id_inspeccion) AS inspecciones_totales,
    SUM(CASE WHEN i.resultado = 'Rechazado' THEN 1 ELSE 0 END) AS inspecciones_rechazadas,
    ROUND(
        (SUM(CASE WHEN i.resultado = 'Rechazado' THEN 1.0 ELSE 0 END) / 
         COUNT(i.id_inspeccion)) * 100, 
        2
    ) AS tasa_rechazo_porcentaje
FROM inspecciones_calidad i
JOIN ordenes_produccion o ON i.id_orden = o.id_orden
JOIN productos p ON o.id_producto = p.id_producto
GROUP BY p.nombre_producto
HAVING COUNT(i.id_inspeccion) > 0;
3. Reporte de Calidad por Inspector
sql
SELECT 
    e.nombre AS inspector,
    e.puesto,
    e.departamento,
    COUNT(i.id_inspeccion) AS inspecciones_realizadas,
    SUM(CASE WHEN i.resultado = 'Aprobado' THEN 1 ELSE 0 END) AS aprobadas,
    SUM(CASE WHEN i.resultado = 'Rechazado' THEN 1 ELSE 0 END) AS rechazadas,
    COALESCE(GROUP_CONCAT(DISTINCT p.nombre_producto), 'N/A') AS productos_inspected
FROM empleados e
LEFT JOIN inspecciones_calidad i ON e.id_empleado = i.id_empleado
LEFT JOIN ordenes_produccion o ON i.id_orden = o.id_orden
LEFT JOIN productos p ON o.id_producto = p.id_producto
GROUP BY e.id_empleado
ORDER BY inspecciones_realizadas DESC;
4. Análisis de No Conformidades por Severidad
sql
SELECT 
    n.severidad,
    COUNT(n.id_nc) AS cantidad_nc,
    GROUP_CONCAT(DISTINCT SUBSTR(n.descripcion, 1, 30) || '...') AS descripciones_resumen,
    MIN(n.fecha_reporte) AS primera_fecha,
    MAX(n.fecha_reporte) AS ultima_fecha,
    ROUND(
        COUNT(n.id_nc) * 100.0 / (SELECT COUNT(*) FROM no_conformidades), 
        2
    ) AS porcentaje_total
FROM no_conformidades n
GROUP BY n.severidad
ORDER BY 
    CASE n.severidad
        WHEN 'Alta' THEN 1
        WHEN 'Media' THEN 2
        WHEN 'Baja' THEN 3
    END;
5. Producción por Turno y Mes
sql
SELECT 
    strftime('%Y-%m', o.fecha_produccion) AS mes_produccion,
    o.turno,
    p.categoria,
    SUM(o.cantidad_producida) AS total_producido,
    COUNT(DISTINCT o.id_producto) AS productos_diferentes,
    AVG(o.cantidad_producida) AS promedio_por_orden
FROM ordenes_produccion o
JOIN productos p ON o.id_producto = p.id_producto
GROUP BY mes_produccion, o.turno, p.categoria
HAVING total_producido > 0
ORDER BY mes_produccion DESC, total_producido DESC;
📈 MÉTRICAS DEL SISTEMA
Estadísticas Generales
Métrica	Valor	Descripción
Tablas creadas	5	Estructura relacional completa
Registros totales	27	Datos de prueba cargados
Índices creados	4	Para optimización de consultas
Vistas implementadas	2	Para reportes automatizados
Consultas documentadas	12	Análisis de negocio
Datos por Tabla
Tabla	Registros	Ejemplo de Datos
empleados	5	Técnicos, Inspectores, Supervisores
productos	5	Implantes, Dispositivos electrónicos
ordenes_produccion	7	Producción por turnos (Día/Noche)
inspecciones_calidad	7	Aprobado/Rechazado con fechas
no_conformidades	3	Severidad Alta/Media con descripciones
Métricas de Calidad
Tasa de rechazo general: 28.57% (2 de 7 inspecciones)

Distribución severidad NC: 66.67% Alta, 33.33% Media

Producto con más producción: Cateter X1 (950 unidades)

Turno más productivo: Día (1050 unidades vs 800 noche)

🎓 APRENDIZAJES
Habilidades Técnicas Desarrolladas
Diseño de BD Relacional

Normalización hasta 3FN

Integridad referencial con FOREIGN KEY

Restricciones de dominio con CHECK

SQL Avanzado

JOINs complejos (INNER, LEFT, múltiples)

Agregaciones con GROUP BY y HAVING

Funciones de ventana y fechas

Subconsultas correlacionadas

Optimización

Índices estratégicos

Vistas materializadas

Consultas parametrizadas

Gestión de Proyecto

Documentación técnica

Control de versiones

Pruebas y validación

Aplicación en Entorno Real
Este proyecto simula escenarios reales de:

Control de producción en industria regulada

Trazabilidad de productos médicos

Auditoría de procesos de calidad

Reportes para gestión y compliance

👨‍💼 AUTOR Y CONTACTO
Información del Autor
Nombre Completo: Manuel Navidad Valverde
Rol: Analista de Datos / Desarrollador de Bases de Datos
Especialidad: SQL, Análisis de Datos, Business Intelligence

Habilidades Demostradas
✅ Diseño e implementación de bases de datos relacionales

✅ Consultas SQL complejas y optimización

✅ Análisis de datos del mundo real

✅ Documentación técnica profesional

✅ Gestión de proyectos de datos

Contacto y Portafolio
linkedin.com/in/manuel-navidad-valverde-4a2879214

GitHub: https://github.com/Navidad-Manuel

Portafolio: tusitio.com

Email: manuelnavidad2315@gmail.com

Disponibilidad
📅 Fecha del Proyecto: Marzo 2026

🎯 Propósito: Portafolio técnico / Demostración de habilidades

📄 Licencia: MIT License

🔗 ENLACES DE INTERÉS
Documentación Oficial SQLite

DB Browser for SQLite

Guía de SQL - W3Schools

Best Practices SQLite

📄 LICENCIA
Este proyecto está bajo la Licencia MIT. Ver el archivo LICENSE para más detalles.

text
MIT License
Copyright (c) 2026 [Manuel Navidad Valverde]

Permiso concedido, libre de cargos, a cualquier persona que obtenga una copia
de este software y archivos de documentación asociados...
⭐ Si este proyecto te resulta útil, considera darle una estrella en GitHub!

Última actualización: Marzo 2026
Estado del proyecto: ✅ Completado y Funcional