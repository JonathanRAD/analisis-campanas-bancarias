-- ============================================================
-- Script: 02_limpieza_datos.sql
-- Descripcion: Consultas de limpieza y transformacion de datos
-- Autor: Jonathan Rujel
-- Fecha: 2025
-- Base de datos: SQLite
-- ============================================================

-- Vista de datos limpios: excluir registros con valores desconocidos
-- en variables criticas
CREATE VIEW IF NOT EXISTS vista_datos_limpios AS
SELECT
    id,
    edad,
    trabajo,
    estado_civil,
    educacion,
    credito_mora,
    hipoteca,
    prestamo_personal,
    tipo_contacto,
    mes_contacto,
    dia_semana,
    duracion_llamada,
    num_contactos_campana,
    CASE
        WHEN dias_ultimo_contacto = 999 THEN NULL
        ELSE dias_ultimo_contacto
    END AS dias_ultimo_contacto,
    contactos_previos,
    resultado_campana_anterior,
    tasa_variacion_empleo,
    indice_precios_consumo,
    indice_confianza_consumidor,
    euribor_3m,
    num_empleados,
    deposito_plazo
FROM campanas_banco
WHERE trabajo != 'unknown'
  AND educacion != 'unknown';

-- Verificar registros con duracion de llamada = 0 (llamadas sin efecto)
SELECT COUNT(*) AS llamadas_sin_efecto
FROM campanas_banco
WHERE duracion_llamada = 0;

-- Distribucion de valores desconocidos por columna
SELECT
    'trabajo' AS columna,
    COUNT(*) AS total_desconocidos,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM campanas_banco), 2) AS porcentaje
FROM campanas_banco WHERE trabajo = 'unknown'
UNION ALL
SELECT
    'educacion',
    COUNT(*),
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM campanas_banco), 2)
FROM campanas_banco WHERE educacion = 'unknown'
UNION ALL
SELECT
    'credito_mora',
    COUNT(*),
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM campanas_banco), 2)
FROM campanas_banco WHERE credito_mora = 'unknown';
