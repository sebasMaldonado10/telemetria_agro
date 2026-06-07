# Instrucciones para usar Metabase

Este proyecto utiliza Metabase para visualizar indicadores de telemetría agro a partir de una base PostgreSQL.

## Levantar Metabase con Docker

Desde la carpeta raíz del proyecto ejecutar:

```bash
docker compose up -d
```

Verificar que el contenedor esté activo:

```bash
docker ps
```

El contenedor esperado es:

```text
metabase_bi_agro
```

## Acceder a Metabase

Abrir en el navegador:

```text
http://localhost:3000
```

La primera vez puede tardar algunos minutos en iniciar.

## Conectar PostgreSQL

En Metabase, agregar una nueva base de datos PostgreSQL.

Datos generales:

```text
Tipo: PostgreSQL
Host: localhost
Puerto: 5432
Base de datos: telemetria_agro
Usuario: usuario_configurado_en_postgresql
Contraseña: contraseña_configurada_en_postgresql
```

En este proyecto se utilizó `network_mode: "host"` en Docker Compose para permitir que Metabase acceda al PostgreSQL local usando `localhost`.

No se incluyen credenciales reales en el repositorio por seguridad.

## Vistas principales

Las visualizaciones del dashboard se basan principalmente en estas vistas:

```text
vw_resumen_maquinas
vw_eficiencia_maquinas
vw_alertas_por_maquina
vw_actividad_concesionario
vw_evolucion_diaria
```

## Dashboard

Nombre del dashboard:

```text
Dashboard Operativo de Telemetría Agro
```

Tarjetas incluidas:

* Total de máquinas
* Total de horas trabajadas
* Consumo total de combustible
* Máquinas con más horas trabajadas
* Eficiencia por máquina
* Alertas por severidad y máquina
* Actividad por concesionario
* Evolución diaria de horas trabajadas

## Capturas del dashboard

![Captura 1](../docs/capturas_dashboard/cap_dash_1.png)

![Captura 2](../docs/capturas_dashboard/cap_dash_2.png)

![Captura 3](../docs/capturas_dashboard/cap_dash_3.png)

## Apagar Metabase

Para detener Metabase:

```bash
docker compose down
```

## Ver logs del contenedor

Si Metabase no inicia correctamente, se pueden revisar los logs con:

```bash
docker logs metabase_bi_agro
```
