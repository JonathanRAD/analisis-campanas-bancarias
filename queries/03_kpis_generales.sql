-- ============================================================
-- Script: 03_kpis_generales.sql
-- Descripcion: Calculo de KPIs generales de la campana
-- Autor: Jonathan Rujel
-- Fecha: 2025
-- Base de datos: SQLite
-- ============================================================

-- KPI 1: Tasa de conversion general
SELECT
    COUNT(*) AS total_clientes,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS clientes_convertidos,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion_porcentaje
FROM campanas_banco;

-- KPI 2: Duracion promedio de llamada por resultado
SELECT
    deposito_plazo AS resultado,
    COUNT(*) AS total_contactos,
    ROUND(AVG(duracion_llamada), 1) AS duracion_promedio_seg,
    ROUND(AVG(duracion_llamada) / 60.0, 1) AS duracion_promedio_min
FROM campanas_banco
GROUP BY deposito_plazo;

-- KPI 3: Numero promedio de contactos necesarios para conversion
SELECT
    deposito_plazo AS resultado,
    ROUND(AVG(num_contactos_campana), 2) AS promedio_contactos,
    MAX(num_contactos_campana) AS max_contactos
FROM campanas_banco
GROUP BY deposito_plazo;

-- KPI 4: Tasa de conversion por canal de contacto
SELECT
    tipo_contacto,
    COUNT(*) AS total_contactos,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS convertidos,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion
FROM campanas_banco
GROUP BY tipo_contacto
ORDER BY tasa_conversion DESC;

-- KPI 5: Efectividad por campana anterior
SELECT
    resultado_campana_anterior,
    COUNT(*) AS total,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS convertidos,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion
FROM campanas_banco
GROUP BY resultado_campana_anterior
ORDER BY tasa_conversion DESC;
