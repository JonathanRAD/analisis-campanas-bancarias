-- ============================================================
-- Script: 01_crear_tabla.sql
-- Descripcion: Creacion de la tabla principal para almacenar
--              los datos de campanas de marketing bancario
-- Autor: Jonathan Rujel
-- Fecha: 2025
-- Base de datos: SQLite
-- ============================================================

-- Eliminar tabla si existe para recrearla
DROP TABLE IF EXISTS campanas_banco;

-- Crear tabla principal con los datos del dataset Bank Marketing
CREATE TABLE campanas_banco (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    edad INTEGER NOT NULL,
    trabajo VARCHAR(50),
    estado_civil VARCHAR(20),
    educacion VARCHAR(50),
    credito_mora VARCHAR(10),
    hipoteca VARCHAR(10),
    prestamo_personal VARCHAR(10),
    tipo_contacto VARCHAR(20),
    mes_contacto VARCHAR(10),
    dia_semana VARCHAR(10),
    duracion_llamada INTEGER,
    num_contactos_campana INTEGER,
    dias_ultimo_contacto INTEGER,
    contactos_previos INTEGER,
    resultado_campana_anterior VARCHAR(20),
    tasa_variacion_empleo REAL,
    indice_precios_consumo REAL,
    indice_confianza_consumidor REAL,
    euribor_3m REAL,
    num_empleados REAL,
    deposito_plazo VARCHAR(5) -- Variable objetivo: 'si' o 'no'
);

-- Crear indices para optimizar consultas frecuentes
CREATE INDEX idx_deposito ON campanas_banco(deposito_plazo);
CREATE INDEX idx_trabajo ON campanas_banco(trabajo);
CREATE INDEX idx_mes ON campanas_banco(mes_contacto);
CREATE INDEX idx_educacion ON campanas_banco(educacion);
