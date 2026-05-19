# Flujo del Proceso de Análisis de Datos - Campañas de Marketing Bancario

## Documentación de Proceso (Estilo Bizagi/BPMN)

---

## 1. Diagrama de Proceso General

```
┌─────────────┐    ┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌─────────────┐
│   INICIO    │───▶│  EXTRACCIÓN  │───▶│   LIMPIEZA   │───▶│   ANÁLISIS   │───▶│   REPORTE   │
│             │    │   DE DATOS   │    │     Y ETL    │    │     EDA      │    │   Y EXPORT  │
└─────────────┘    └──────────────┘    └──────────────┘    └──────────────┘    └─────────────┘
                          │                    │                    │                    │
                          ▼                    ▼                    ▼                    ▼
                   ┌──────────────┐    ┌──────────────┐    ┌──────────────┐    ┌─────────────┐
                   │  Dataset UCI │    │   Valores    │    │ Estadísticas │    │  Archivos   │
                   │  Bank Mktg   │    │  Nulos/Desc. │    │   y KPIs     │    │  .xlsx/.csv │
                   └──────────────┘    └──────────────┘    └──────────────┘    └─────────────┘
```

---

## 2. Descripción Detallada de Actividades

### 2.1 Evento de Inicio
| Atributo | Detalle |
|----------|---------|
| **Nombre** | Inicio del proceso de análisis |
| **Tipo** | Evento de inicio simple |
| **Disparador** | Solicitud de análisis de efectividad de campaña |
| **Responsable** | Analista de Datos |

---

### 2.2 Actividad 1: Extracción de Datos
| Atributo | Detalle |
|----------|---------|
| **Nombre** | Extracción de datos fuente |
| **Tipo** | Tarea de servicio (automatizada) |
| **Entrada** | Dataset UCI Bank Marketing (CSV) |
| **Salida** | Base de datos SQLite poblada |
| **Herramientas** | Python (pandas), SQLite |
| **Script asociado** | `queries/01_crear_tabla.sql` |

**Descripción del subproceso:**
1. Leer archivo CSV con separador `;`
2. Renombrar columnas a español
3. Crear base de datos SQLite
4. Insertar registros en tabla `campanas_banco`
5. Crear índices para optimización

---

### 2.3 Actividad 2: Limpieza y Transformación (ETL)
| Atributo | Detalle |
|----------|---------|
| **Nombre** | Limpieza y preparación de datos |
| **Tipo** | Tarea de usuario (semi-automatizada) |
| **Entrada** | Tabla `campanas_banco` (datos crudos) |
| **Salida** | Vista `vista_datos_limpios` |
| **Herramientas** | SQL (SQLite), Python (pandas) |
| **Script asociado** | `queries/02_limpieza_datos.sql` |

**Reglas de negocio aplicadas:**
- Excluir registros con valores `unknown` en campos críticos (trabajo, educación)
- Transformar `dias_ultimo_contacto = 999` a `NULL` (sin contacto previo)
- Identificar y documentar llamadas con duración 0 (sin efecto)
- Reportar distribución de valores desconocidos

**Compuerta de decisión:**
```
                    ┌──────────────┐
                    │  ¿Datos con  │
                    │   valores    │──── SÍ ──── Aplicar reglas de limpieza
                    │ desconocidos?│
                    └──────┬───────┘
                           │
                          NO
                           │
                           ▼
                    Continuar al análisis
```

---

### 2.4 Actividad 3: Análisis Exploratorio de Datos (EDA)
| Atributo | Detalle |
|----------|---------|
| **Nombre** | Análisis descriptivo y exploratorio |
| **Tipo** | Tarea de usuario |
| **Entrada** | Datos limpios |
| **Salida** | Visualizaciones, tablas de KPIs, insights |
| **Herramientas** | Python (pandas, matplotlib, seaborn) |
| **Scripts asociados** | `queries/03_kpis_generales.sql`, `queries/04_analisis_segmentos.sql`, `queries/05_tendencias_campana.sql` |

**Sub-actividades:**
1. **Cálculo de KPIs generales** → Tasa de conversión, duración promedio, contactos promedio
2. **Análisis de segmentos** → Por edad, trabajo, educación, estado civil
3. **Análisis de tendencias** → Mensual, semanal, correlación con indicadores económicos
4. **Generación de visualizaciones:**
   - Gráfico de tendencia mensual (línea)
   - Gráfico de distribución de edades (histograma)
   - Tabla resumen de KPIs (tabla formateada)
   - Gráfico de barras por segmento laboral

---

### 2.5 Actividad 4: Generación de Reportes y Exportación
| Atributo | Detalle |
|----------|---------|
| **Nombre** | Exportación para Power BI y presentación |
| **Tipo** | Tarea de servicio (automatizada) |
| **Entrada** | Resultados del análisis |
| **Salida** | Archivos `.xlsx` y `.csv` listos para Power BI |
| **Herramientas** | Python (openpyxl, pandas) |

**Archivos generados:**
| Archivo | Contenido | Uso |
|---------|-----------|-----|
| `kpis_generales.xlsx` | Tabla de KPIs principales | Dashboard ejecutivo |
| `segmentos_clientes.xlsx` | Análisis por segmentos | Análisis detallado |
| `tendencias_mensuales.csv` | Serie temporal de conversiones | Gráfico de tendencia |
| `datos_limpios_powerbi.csv` | Dataset completo limpio | Modelo de datos |

---

### 2.6 Evento de Fin
| Atributo | Detalle |
|----------|---------|
| **Nombre** | Fin del proceso |
| **Tipo** | Evento de fin simple |
| **Resultado** | Análisis completado, archivos listos para presentación |

---

## 3. Roles y Responsabilidades (RACI)

| Actividad | Analista de Datos | Gerente de Marketing | TI/Infraestructura |
|-----------|:-----------------:|:--------------------:|:------------------:|
| Extracción de datos | **R/A** | I | C |
| Limpieza ETL | **R/A** | I | - |
| Análisis EDA | **R/A** | C | - |
| Generación de reportes | **R** | **A** | I |
| Toma de decisiones | I | **R/A** | - |

*R = Responsable, A = Aprobador, C = Consultado, I = Informado*

---

## 4. Indicadores del Proceso

| KPI del Proceso | Meta | Frecuencia |
|-----------------|------|------------|
| Tiempo de procesamiento de datos | < 5 minutos | Por ejecución |
| Completitud de datos (sin nulos críticos) | > 95% | Por dataset |
| Número de visualizaciones generadas | ≥ 3 | Por análisis |
| Archivos exportados correctamente | 100% | Por ejecución |

---

## 5. Herramientas del Proceso

| Fase | Herramienta | Versión |
|------|-------------|---------|
| Extracción | Python + pandas | 3.12 / 2.x |
| Almacenamiento | SQLite | 3.x |
| Análisis | pandas + seaborn + matplotlib | Últimas versiones |
| Exportación | openpyxl | 3.x |
| Visualización BI | Power BI Desktop | Compatible |
| Modelado de procesos | Bizagi Modeler | Referencia |

---

*Documento generado como parte del proyecto de análisis de campañas bancarias.*
*Universidad Privada del Norte - Ingeniería de Sistemas Computacionales*
