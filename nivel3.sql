-- Nivel 3 — JOINS (INNER, LEFT), búsquedas multi-tabla

--1. Listado de **visitantes con su categoría de alojamiento y el nombre del parque** que hospedan.
SELECT 
    v.id AS visitante_id,
    v.nombre AS visitante_nombre,
    a.categoria AS alojamiento_categoria,
    pn.nombre AS parque_natural 
FROM visitante v  
INNER JOIN alojamiento a ON v.alojamiento_id = a.id INNER JOIN parque_natural pn ON a.parque_natural_id = pn.id ORDER BY v.id;
--2. **Entradas** (nombre y ubicacion) junto con el **nombre del parque** al que pertenecen.
SELECT 
    e.nombre AS entrada_nombre,
    e.ubicacion AS entrada_ubicacion,
    pn.nombre AS parque_natural
FROM entrada e
INNER JOIN parque_natural pn ON e.id_parque = pn.id ORDER BY e.id;
--3. **Personal de vigilancia** con **nombre del empleado**, **nombre del área** y **marca del vehículo**.
SELECT 
    pp.nombre AS empleado_nombre,
    a.nombre AS area_nombre,
    v.marca AS vehiculo_marca
FROM personal_de_vigilancia pv
INNER JOIN personal_parque pp ON pv.personal_parque_id = pp.id
INNER JOIN area2 a ON pv.area2_id = a.id
INNER JOIN vehiculo v ON pv.vehiculo_id = v.id
ORDER BY pv.id;
--4. **Especies** con su **investigador (funciones)** y el **parque** donde se ubican (a través de `area2`).
SELECT 
    e.denominacion_vulgar AS especie_nombre,
    e.tipo AS especie_tipo,
    pi.funciones AS investigador_funciones,
    pp.nombre AS investigador_nombre,
    pn.nombre AS parque_natural
FROM especie e
INNER JOIN personal_investigador pi ON e.personal_investigador_id = pi.id
INNER JOIN personal_parque pp ON pi.personal_parque_id = pp.id
INNER JOIN area2 a ON e.area2_id = a.id
INNER JOIN parque_natural pn ON a.parque_id = pn.id
ORDER BY e.id;
--5. **Entidades** y sus **departamentos** (nombre_entidad, nombre_departamento). Incluir entidades **sin departamento** (LEFT JOIN).
SELECT 
    e.nombre AS nombre_entidad,
    d.departamentos AS nombre_departamento,
    d.region AS region
FROM entidad e
LEFT JOIN departamento d ON e.departamento_id = d.id
ORDER BY e.id;
--6. **Personal investigador** con **título** y **fecha** de su titulación.
SELECT 
    pp.nombre AS investigador_nombre,
    pp.cedula AS investigador_cedula,
    pi.funciones AS funciones,
    t.titulo AS titulo,
    t.fecha AS fecha_titulacion
FROM personal_investigador pi
INNER JOIN personal_parque pp ON pi.personal_parque_id = pp.id
INNER JOIN titulacion t ON pi.titulacion_id = t.id
ORDER BY pi.id;