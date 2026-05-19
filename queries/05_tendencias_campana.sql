-- ============================================================
-- Script: 05_tendencias_campana.sql
-- Descripcion: Analisis de tendencias temporales de la campana
-- Autor: Jonathan Rujel
-- Fecha: 2025
-- Base de datos: SQLite
-- ============================================================

-- Tendencia mensual de contactos y conversiones
SELECT
    mes_contacto,
    COUNT(*) AS total_contactos,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS conversiones,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion
FROM campanas_banco
GROUP BY mes_contacto
ORDER BY
    CASE mes_contacto
        WHEN 'mar' THEN 1 WHEN 'apr' THEN 2 WHEN 'may' THEN 3
        WHEN 'jun' THEN 4 WHEN 'jul' THEN 5 WHEN 'aug' THEN 6
        WHEN 'sep' THEN 7 WHEN 'oct' THEN 8 WHEN 'nov' THEN 9
        WHEN 'dec' THEN 10
    END;

-- Tendencia por dia de la semana
SELECT
    dia_semana,
    COUNT(*) AS total_contactos,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS conversiones,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion,
    ROUND(AVG(duracion_llamada), 1) AS duracion_promedio
FROM campanas_banco
GROUP BY dia_semana
ORDER BY
    CASE dia_semana
        WHEN 'mon' THEN 1 WHEN 'tue' THEN 2 WHEN 'wed' THEN 3
        WHEN 'thu' THEN 4 WHEN 'fri' THEN 5
    END;

-- Relacion entre indicadores economicos y conversion
SELECT
    ROUND(euribor_3m, 1) AS euribor_rango,
    COUNT(*) AS total_contactos,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS conversiones,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion,
    ROUND(AVG(tasa_variacion_empleo), 2) AS var_empleo_promedio
FROM campanas_banco
GROUP BY euribor_rango
ORDER BY euribor_rango;

-- Resumen ejecutivo para Power BI
SELECT
    'Total Clientes Contactados' AS kpi, CAST(COUNT(*) AS TEXT) AS valor
FROM campanas_banco
UNION ALL
SELECT
    'Clientes Convertidos', CAST(SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS TEXT)
FROM campanas_banco
UNION ALL
SELECT
    'Tasa de Conversion (%)',
    CAST(ROUND(SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS TEXT)
FROM campanas_banco
UNION ALL
SELECT
    'Duracion Promedio Llamada (seg)', CAST(ROUND(AVG(duracion_llamada), 1) AS TEXT)
FROM campanas_banco
UNION ALL
SELECT
    'Contactos Promedio por Cliente', CAST(ROUND(AVG(num_contactos_campana), 2) AS TEXT)
FROM campanas_banco;
