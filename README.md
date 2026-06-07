# Dashboard BI de Telemetría Agro

Proyecto básico de Business Intelligence orientado al análisis de telemetría de maquinaria agrícola.

El objetivo del proyecto es simular un escenario AgTech donde se registran datos operativos de máquinas agrícolas y se construyen indicadores para analizar uso, eficiencia, consumo y alertas.

Este proyecto fue desarrollado como práctica para aplicar conceptos de SQL, PostgreSQL, Metabase, Docker y análisis orientado a negocio.

## Tecnologías utilizadas

* PostgreSQL
* pgAdmin
* Metabase
* Docker Compose
* SQL
* Git/GitHub
* ChatGPT como copiloto de trabajo

## Contexto del proyecto

La base de datos simula información relacionada con:

* Concesionarios
* Clientes agropecuarios
* Máquinas agrícolas
* Datos de telemetría
* Alertas operativas

El análisis busca responder preguntas como:

* ¿Cuántas máquinas están registradas?
* ¿Cuántas horas trabajaron en total?
* ¿Cuánto combustible consumieron?
* ¿Qué máquinas trabajaron más horas?
* ¿Qué máquinas fueron más eficientes?
* ¿Qué máquinas generaron más alertas?
* ¿Qué concesionario concentra mayor actividad?
* ¿Cómo evolucionó el trabajo diario?

## Modelo de datos

El modelo está compuesto por las siguientes entidades principales:

* `concesionarios`
* `clientes`
* `maquinas`
* `telemetria`
* `alertas`

Relación general:

```text
concesionarios
      ↓
   clientes
      ↓
   maquinas
   ↓      ↓
telemetria alertas
```

## Vistas SQL utilizadas

Para facilitar el análisis en Metabase se crearon vistas SQL:

* `vw_resumen_maquinas`
* `vw_eficiencia_maquinas`
* `vw_alertas_por_maquina`
* `vw_actividad_concesionario`
* `vw_evolucion_diaria`

Estas vistas permiten trabajar con datos ya preparados para visualización.

## Dashboard en Metabase

El dashboard principal se llama:

```text
Dashboard Operativo de Telemetría Agro
```

Incluye los siguientes indicadores:

* Total de máquinas
* Total de horas trabajadas
* Consumo total de combustible
* Máquinas con más horas trabajadas
* Eficiencia por máquina
* Alertas por severidad y máquina
* Actividad por concesionario
* Evolución diaria de horas trabajadas

## Capturas del dashboard

![Captura 1](docs/capturas_dashboard/cap_dash_1.png)

![Captura 2](docs/capturas_dashboard/cap_dash_2.png)

![Captura 3](docs/capturas_dashboard/cap_dash_3.png)

## Cómo levantar Metabase

El proyecto incluye un archivo `docker-compose.yml` para ejecutar Metabase con Docker.

Comando para iniciar:

```bash
docker compose up -d
```

Luego ingresar en el navegador a:

```text
http://localhost:3000
```

## Conexión a PostgreSQL

La base utilizada en el proyecto es:

```text
telemetria_agro
```

Metabase se conecta a PostgreSQL para leer las tablas y vistas creadas previamente.

En este proyecto se utilizó `network_mode: "host"` en Docker Compose para permitir que Metabase acceda al PostgreSQL local mediante `localhost`.

## Uso de IA como copiloto

Durante el desarrollo se utilizó ChatGPT como copiloto para planificar el proyecto, diseñar el modelo de datos, revisar consultas SQL, resolver problemas de configuración y documentar el trabajo.

Más detalle en:

```text
docs/uso_ia_copiloto.md
```

## Objetivo profesional

El proyecto busca demostrar una base práctica en Business Intelligence, SQL analítico, modelado de datos, visualización en Metabase y orientación a preguntas de negocio dentro de un contexto AgTech.

