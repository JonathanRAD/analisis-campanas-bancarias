-- ============================================================
-- Script: 04_analisis_segmentos.sql
-- Descripcion: Analisis de segmentos de clientes
-- Autor: Jonathan Rujel
-- Fecha: 2025
-- Base de datos: SQLite
-- ============================================================

-- Segmentacion por grupo de edad
SELECT
    CASE
        WHEN edad BETWEEN 18 AND 25 THEN '18-25 Jovenes'
        WHEN edad BETWEEN 26 AND 35 THEN '26-35 Adultos Jovenes'
        WHEN edad BETWEEN 36 AND 45 THEN '36-45 Adultos'
        WHEN edad BETWEEN 46 AND 55 THEN '46-55 Adultos Mayores'
        WHEN edad BETWEEN 56 AND 65 THEN '56-65 Pre-jubilacion'
        ELSE '65+ Jubilados'
    END AS grupo_edad,
    COUNT(*) AS total_clientes,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS convertidos,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion
FROM campanas_banco
GROUP BY grupo_edad
ORDER BY grupo_edad;

-- Segmentacion por tipo de trabajo
SELECT
    trabajo,
    COUNT(*) AS total_clientes,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS convertidos,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion,
    ROUND(AVG(duracion_llamada), 1) AS duracion_promedio
FROM campanas_banco
WHERE trabajo != 'unknown'
GROUP BY trabajo
ORDER BY tasa_conversion DESC;

-- Segmentacion por nivel educativo
SELECT
    educacion,
    COUNT(*) AS total_clientes,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS convertidos,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion
FROM campanas_banco
WHERE educacion != 'unknown'
GROUP BY educacion
ORDER BY tasa_conversion DESC;

-- Segmentacion cruzada: estado civil + hipoteca
SELECT
    estado_civil,
    hipoteca,
    COUNT(*) AS total_clientes,
    SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) AS convertidos,
    ROUND(
        SUM(CASE WHEN deposito_plazo = 'si' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS tasa_conversion
FROM campanas_banco
GROUP BY estado_civil, hipoteca
ORDER BY tasa_conversion DESC;
