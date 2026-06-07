CREATE VIEW vw_resumen_maquinas AS
SELECT 
    m.id AS maquina_id,
    m.numero_serie,
    m.modelo,
    m.tipo,
    c.nombre AS cliente,
    co.nombre AS concesionario,
    SUM(t.horas_trabajo) AS total_horas,
    SUM(t.hectareas_trabajadas) AS total_hectareas,
    SUM(t.consumo_litros) AS total_consumo_litros
FROM telemetria t
JOIN maquinas m ON t.maquina_id = m.id
JOIN clientes c ON m.cliente_id = c.id
JOIN concesionarios co ON c.concesionario_id = co.id
GROUP BY 
    m.id,
    m.numero_serie,
    m.modelo,
    m.tipo,
    c.nombre,
    co.nombre;

CREATE VIEW vw_eficiencia_maquinas AS
SELECT 
    m.id AS maquina_id,
    m.numero_serie,
    m.modelo,
    m.tipo,
    c.nombre AS cliente,
    co.nombre AS concesionario,
    ROUND(
        SUM(t.hectareas_trabajadas) / NULLIF(SUM(t.consumo_litros), 0),
        2
    ) AS hectareas_por_litro
FROM telemetria t
JOIN maquinas m ON t.maquina_id = m.id
JOIN clientes c ON m.cliente_id = c.id
JOIN concesionarios co ON c.concesionario_id = co.id
GROUP BY 
    m.id,
    m.numero_serie,
    m.modelo,
    m.tipo,
    c.nombre,
    co.nombre;

CREATE VIEW vw_alertas_por_maquina AS
SELECT 
    m.id AS maquina_id,
    m.numero_serie,
    m.modelo,
    c.nombre AS cliente,
    co.nombre AS concesionario,
    COUNT(a.id) AS total_alertas,
    COUNT(*) FILTER (WHERE a.severidad = 'Alta') AS alertas_altas,
    COUNT(*) FILTER (WHERE a.severidad = 'Media') AS alertas_medias,
    COUNT(*) FILTER (WHERE a.severidad = 'Baja') AS alertas_bajas
FROM maquinas m
LEFT JOIN alertas a ON m.id = a.maquina_id
JOIN clientes c ON m.cliente_id = c.id
JOIN concesionarios co ON c.concesionario_id = co.id
GROUP BY 
    m.id,
    m.numero_serie,
    m.modelo,
    c.nombre,
    co.nombre;

CREATE VIEW vw_actividad_concesionario AS
SELECT 
    co.id AS concesionario_id,
    co.nombre AS concesionario,
    co.ciudad,
    co.provincia,
    SUM(t.horas_trabajo) AS total_horas,
    SUM(t.hectareas_trabajadas) AS total_hectareas,
    SUM(t.consumo_litros) AS total_consumo_litros
FROM telemetria t
JOIN maquinas m ON t.maquina_id = m.id
JOIN clientes c ON m.cliente_id = c.id
JOIN concesionarios co ON c.concesionario_id = co.id
GROUP BY 
    co.id,
    co.nombre,
    co.ciudad,
    co.provincia;

CREATE VIEW vw_evolucion_diaria AS
SELECT 
    fecha,
    SUM(horas_trabajo) AS horas_totales,
    SUM(hectareas_trabajadas) AS hectareas_totales,
    SUM(consumo_litros) AS consumo_total_litros,
    ROUND(AVG(temperatura_motor), 2) AS temperatura_promedio,
    ROUND(AVG(velocidad_promedio), 2) AS velocidad_promedio
FROM telemetria
GROUP BY fecha
ORDER BY fecha;