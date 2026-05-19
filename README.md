# Análisis de Campañas de Marketing Bancario

## Descripción del Proyecto

Proyecto de análisis de datos que evalúa la efectividad de campañas de marketing telefónico de una institución bancaria. Se analizan más de 41,000 registros de clientes contactados para identificar patrones de conversión, segmentos rentables y tendencias temporales.

El objetivo es generar insights accionables para optimizar futuras campañas comerciales, presentando los resultados de forma clara tanto para equipos técnicos como para la gerencia.

---

## Estructura del Proyecto

```
analisis-campanas-bancarias/
│
├── data/                          # Datos fuente y base de datos
│   ├── banco_marketing_completo.csv   # Dataset original (UCI Bank Marketing)
│   └── banco_marketing.db            # Base de datos SQLite (generada)
│
├── notebooks/                     # Jupyter Notebooks con el análisis
│   └── analisis_campanas_bancarias.ipynb
│
├── queries/                       # Consultas SQL documentadas
│   ├── 01_crear_tabla.sql            # DDL - Creación de tabla
│   ├── 02_limpieza_datos.sql         # Limpieza y transformación
│   ├── 03_kpis_generales.sql         # KPIs principales
│   ├── 04_analisis_segmentos.sql     # Análisis por segmentos
│   └── 05_tendencias_campana.sql     # Tendencias temporales
│
├── outputs/                       # Archivos exportados (Power BI ready)
│   ├── images/                       # Visualizaciones para README
│   │   ├── tendencia_mensual.png
│   │   ├── distribucion_edades.png
│   │   ├── kpis_segmentos.png
│   │   └── indicadores_economicos.png
│   ├── datos_limpios_powerbi.csv     # Dataset limpio completo
│   ├── kpis_generales.xlsx           # Tabla de KPIs principales
│   ├── segmentos_clientes.xlsx       # Análisis por segmentos
│   └── tendencias_mensuales.csv      # Serie temporal
│
├── docs/                          # Documentación del proceso
│   └── process_flow.md               # Flujo del proceso (estilo Bizagi/BPMN)
│
├── requirements.txt               # Dependencias del proyecto
└── README.md                      # Este archivo
```

---

## Dataset

| Atributo | Detalle |
|----------|---------|
| **Fuente** | [UCI Machine Learning Repository - Bank Marketing](https://archive.ics.uci.edu/ml/datasets/Bank+Marketing) |
| **Registros** | 41,188 clientes |
| **Variables** | 20 atributos + 1 variable objetivo |
| **Período** | Mayo 2008 - Noviembre 2010 |
| **Institución** | Banco portugués (campañas telefónicas) |
| **Variable objetivo** | ¿El cliente aceptó un depósito a plazo fijo? (sí/no) |

---

## Herramientas Utilizadas

| Herramienta | Uso |
|-------------|-----|
| **Python 3.12** | Lenguaje principal de análisis |
| **pandas** | Manipulación y análisis de datos |
| **matplotlib** | Visualizaciones estáticas |
| **seaborn** | Visualizaciones estadísticas |
| **SQLite** | Base de datos relacional para consultas SQL |
| **openpyxl** | Exportación a formato Excel (.xlsx) |
| **Jupyter Notebook** | Entorno de desarrollo y presentación |
| **Power BI** | Herramienta destino para dashboards (compatible) |

---

## Cómo Ejecutar el Proyecto

### Requisitos Previos
- Python 3.9 o superior
- pip (gestor de paquetes de Python)

### Instalación

```bash
# 1. Clonar el repositorio
git clone https://github.com/JonathanRAD/analisis-campanas-bancarias.git
cd analisis-campanas-bancarias

# 2. Instalar dependencias
pip install -r requirements.txt

# 3. Ejecutar el notebook
jupyter notebook notebooks/analisis_campanas_bancarias.ipynb
```

### Ejecución Rápida (sin Jupyter)
```bash
# Ejecutar el notebook como script
jupyter nbconvert --to notebook --execute notebooks/analisis_campanas_bancarias.ipynb
```

---

## Resultados Principales

### KPIs de la Campaña

| KPI | Valor | Interpretación |
|-----|-------|----------------|
| **Total Clientes Contactados** | 41,188 | Universo total de la campaña |
| **Tasa de Conversión** | 11.27% | De cada 100 contactados, ~11 aceptaron |
| **Duración Promedio de Llamada** | 258.3 seg (~4.3 min) | Llamadas exitosas tienden a ser más largas |
| **Contactos Promedio por Cliente** | 2.57 | Esfuerzo comercial por conversión |

---

## Resultados Visuales

### Tendencia Mensual de Conversión
Evolución de contactos realizados y tasa de conversión a lo largo de los meses de campaña. Se identifican los períodos de mayor efectividad comercial.

![Tendencia Mensual](outputs/images/tendencia_mensual.png)

> **Insight:** Los meses de marzo, septiembre, octubre y diciembre muestran las tasas de conversión más altas (>30%), mientras que mayo concentra el mayor volumen de contactos pero con la menor efectividad.

---

### Distribución de Edades
Comparación de la distribución demográfica entre clientes que aceptaron el depósito y los que no. Permite definir el perfil del cliente ideal.

![Distribución de Edades](outputs/images/distribucion_edades.png)

> **Insight:** Los clientes más jóvenes (18-25) y mayores (65+) presentan mayor proporción de aceptación. Las llamadas con resultado positivo tienden a ser significativamente más largas.

---

### KPIs por Segmento Laboral
Tabla resumen con métricas clave desglosadas por tipo de trabajo. Colores indican nivel de conversión (verde = alto, rojo = bajo).

![KPIs por Segmento](outputs/images/kpis_segmentos.png)

> **Insight:** Estudiantes y jubilados tienen tasas de conversión superiores al 25%, mientras que trabajadores de servicios básicos (blue-collar) presentan la más baja (~7%).

---

### Indicadores Económicos
Relación entre el contexto macroeconómico (tasa Euribor 3M) y la efectividad de la campaña, junto con el mapa de correlaciones entre variables numéricas.

![Indicadores Económicos](outputs/images/indicadores_economicos.png)

> **Insight:** A menor tasa Euribor, mayor tasa de conversión. En entornos de tasas bajas, los clientes buscan activamente mejores rendimientos en depósitos a plazo fijo.

---

## Exportaciones para Power BI

Los archivos en `/outputs` están listos para importarse directamente en Power BI Desktop:

- `datos_limpios_powerbi.csv` → Modelo de datos principal
- `kpis_generales.xlsx` → Tarjetas de KPIs
- `segmentos_clientes.xlsx` → Tablas de desglose
- `tendencias_mensuales.csv` → Gráficos de línea temporal

---

## Documentación del Proceso

El archivo `docs/process_flow.md` contiene la documentación completa del pipeline de datos siguiendo la metodología BPMN/Bizagi, incluyendo:
- Diagrama de flujo del proceso
- Descripción de cada actividad
- Roles y responsabilidades (RACI)
- Indicadores del proceso

---

## Competencias Demostradas

- ✔ Análisis exploratorio de datos (EDA)
- ✔ SQL (consultas, joins, agregaciones, vistas)
- ✔ Visualización de datos (matplotlib, seaborn)
- ✔ Exportación para herramientas BI (Power BI, Excel)
- ✔ Modelado de procesos de negocio (BPMN/Bizagi)
- ✔ Documentación técnica y de negocio
- ✔ Python para análisis de datos
- ✔ Fundamentos de Big Data y ciencia de datos

---

## Autor

**Jonathan Rujel**  
Estudiante de Ingeniería de Sistemas Computacionales  
Universidad Privada del Norte, Lima - Perú  
2025

---

## Licencia

Este proyecto es de uso académico y personal (portafolio).  
Dataset original: [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) - UCI Machine Learning Repository.
