# Retail Sales & Customer Churn Analysis (LATAM)
Proyecto End-to-End de Análisis de Datos utilizando **Python (Pandas, Matplotlib)**, **SQL** y **Power BI** para diagnosticar rentabilidad, ventas por región y la retención de clientes.

## Hallazgos Clave de Negocio
- **Ingresos y Rentabilidad:** **$404M COP** en ventas totales y **$172M COP** en utilidades a través de **497 pedidos** válidos.
- **Categoría Líder fue:** **Tecnología** genera el mayor volumen de ingresos y utilidad neta, seguida por **Moda** y **Hogar**.
- **Oportunidad de Retención (Churn):** El **26.36%** de los clientes (131) figuran como inactivos, representando un foco clave para campañas de fidelización.
- **Calidad de Datos:** Se depuraron registros duplicados, ventas negativas erróneas y se rescataron 31 pedidos sin ciudad asignada ($28M COP) para mantener la integridad financiera.

## Dashboard Ejecutivo (Power BI)
![Dashboard Power BI](dashboard_powerBI_portafolio.png)

## Herramientas Utilizadas
- **Python (`Pandas`, `Matplotlib`):** Limpieza de datos, ingeniería de métricas (`utilidad_cop`, `margen_pct`) y análisis exploratorio (`Copia_de_01_analisis_ventas.ipynb`).
- **SQL** Consultas de agregación, conteo de clientes activos/inactivos y detección de márgenes negativos (`consultas_negocio.sql`).
- **Power BI:** Modelado visual, tarjetas KPI y segmentación interactiva por ciudad (`dashboard_ventas_latam.pbix`).
