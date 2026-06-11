# Motor de Reglas / Alertas - Entrega de Practicas

Repositorio de trabajo realizado durante el periodo de practicas, centrado en la preparacion de la base de datos inicial para un Motor de Reglas orientado a la evaluacion de alertas. El entregable principal es un paquete de scripts Oracle versionado como `1.0.0`, organizado para crear, auditar y revertir el modelo de datos necesario para el runtime de evaluacion y el gobierno tecnico de reglas.

## Indice

- [Descripcion](#descripcion)
- [Tecnologias](#tecnologias)
- [Instalacion y uso](#instalacion-y-uso)
- [Capturas de pantalla y evidencias](#capturas-de-pantalla-y-evidencias)git
- [Funcionalidades principales](#funcionalidades-principales)
- [Arquitectura del proyecto](#arquitectura-del-proyecto)
- [Aprendizajes clave](#aprendizajes-clave)
- [Mejoras futuras](#mejoras-futuras)
- [Autor](#autor)

## Descripcion

El objetivo de la tarea fue preparar el modelo de base de datos propio del Motor de Reglas para que pueda evaluar hechos de alerta, registrar auditoria, controlar duplicados mediante idempotencia y versionar reglas tecnicas.

La entrega diferencia dos bloques de responsabilidad:

| Bloque | Responsabilidad |
| ------ | --------------- |
| `CAL_*` | Runtime de evaluacion: evaluaciones, evidencias, trazas, errores, metricas e idempotencia. |
| `MR_*` | Gobierno tecnico de reglas: artefactos, conjuntos de reglas, versiones, validaciones, auditoria de cambios y asociacion con tipos de alerta externos. |

El proyecto conserva tambien el contexto de aplicacion Java y despliegue asociado al motor:

- Microservicio `motor_reglas_drools-api-ms`.
- Libreria comun `motor_reglas_drools-comun-lib`.
- Chart Helm para despliegue del motor y Redis.

## Tecnologias

- Oracle SQL, SQL*Plus / SQLcl.
- Java 17.
- Maven 3.8+.
- MicroProfile y Open Liberty.
- Drools / DMN con KIE.
- JUnit 5, Mockito y AssertJ.
- Helm, Kubernetes y Redis.
- OpenTelemetry.
- Git.

## Instalacion y uso

### 1. Clonar el repositorio

```bash
git clone <url-del-repositorio>
cd mr
```

### 2. Revisar configuracion de scripts

Antes de ejecutar la instalacion de base de datos, revisar:

```text
tarea/scripts_mr_alertas_1.0.0/scripts/1.0.0/PRE/config.txt
```

Variables principales:

| Variable | Uso |
| -------- | --- |
| `DATA_TABLESPACE` | Tablespace de datos. |
| `IDX_TABLESPACE` | Tablespace de indices. |
| `OWN_USER` | Usuario propietario del esquema. |
| `APP_USER` | Usuario de aplicacion. |
| `APP_ROLE` | Rol o usuario que recibe permisos. |

### 3. Ejecutar instalacion Oracle

Desde SQL*Plus o SQLcl, situarse en:

```text
tarea/scripts_mr_alertas_1.0.0/scripts/1.0.0/PRE
```

Ejecutar:

```sql
@version_1.0.0.sql
```

El script principal carga `config.txt` y ejecuta los bloques de DDL/DML en orden.

### 4. Ejecutar marcha atras

Para revertir la version:

```sql
@undo_version_1.0.0.sql
```

### 5. Compilar el microservicio Java

El proyecto puede requerir acceso al repositorio corporativo de dependencias Maven.

```bash
cd motor_reglas_drools-comun-lib/motor_reglas_drools-api-ms
mvn clean test
mvn clean package
```

Ejecucion local con Liberty:

```bash
mvn liberty:dev
```

### 6. Validar chart Helm

```bash
cd motor_reglas_drools-comun-lib/motor_reglas_drools-helm
helm dependency build
helm template motor-reglas .
```

## Capturas de pantalla y evidencias

Este repositorio no contiene una interfaz grafica propia; por tanto, las capturas recomendadas para documentar la tarea deben mostrar evidencias tecnicas del trabajo:

| Captura sugerida | Contenido recomendado |
| ---------------- | --------------------- |
| `docs/capturas/01_estructura_scripts.png` | Arbol de carpetas `scripts/1.0.0/PRE`. |
| `docs/capturas/02_tablas_cal_mr.png` | Scripts de tablas `CAL_*` y `MR_*`. |
| `docs/capturas/03_ejecucion_version.png` | Ejecucion de `@version_1.0.0.sql` en SQL*Plus/SQLcl. |
| `docs/capturas/04_ejecucion_rollback.png` | Ejecucion de `@undo_version_1.0.0.sql`. |
| `docs/capturas/05_validacion_cno.png` | Resultado de validacion automatica o evidencia equivalente. |

Cuando se anadan las imagenes, se pueden enlazar asi:

```md
![Estructura de scripts](docs/capturas/01_estructura_scripts.png)
![Ejecucion de instalacion](docs/capturas/03_ejecucion_version.png)
```

## Funcionalidades principales

- Creacion del modelo inicial de base de datos para el Motor de Reglas / Alertas.
- Separacion entre datos de ejecucion (`CAL_*`) y gobierno tecnico de reglas (`MR_*`).
- Versionado de scripts mediante carpeta `1.0.0/PRE`.
- Orquestador de instalacion `version_1.0.0.sql`.
- Orquestador de rollback `undo_version_1.0.0.sql`.
- Parametrizacion de usuarios, roles y tablespaces mediante `config.txt`.
- Definicion de tablas, claves primarias, claves foraneas, indices, checks, comentarios y grants.
- Modelo preparado para trazabilidad por evaluacion, evidencia, regla ejecutada, estado, duracion y errores.
- Control de idempotencia para evitar reprocesamiento de hechos duplicados.
- Estructura preparada para asociar tipos de alerta externos con versiones tecnicas de reglas internas.
- Contexto Java modular para dominio, aplicacion, REST, cliente API, Drools y boot.
- Chart Helm de despliegue con dependencia de Redis.

## Arquitectura del proyecto

```text
.
|-- tarea/
|   |-- Tarea.txt
|   |-- guia_entrega_scripts_motor_reglas.pdf
|   `-- scripts_mr_alertas_1.0.0/
|       |-- README_SCRIPTS.md
|       |-- resultado.zip
|       `-- scripts/
|           `-- 1.0.0/
|               `-- PRE/
|                   |-- config.txt
|                   |-- version_1.0.0.sql
|                   |-- undo_version_1.0.0.sql
|                   |-- 01_ddl/
|                   |   |-- 01_sequences/
|                   |   |-- 02_tables/
|                   |   |-- 03_fks/
|                   |   |-- 04_functions/
|                   |   `-- 05_triggers/
|                   `-- 02_dml/
|                       `-- 01_inserts/
|
`-- motor_reglas_drools-comun-lib/
    |-- motor_reglas_drools-api-ms/
    |   |-- motor_reglas_drools-api-ms-domain/
    |   |-- motor_reglas_drools-api-ms-application/
    |   |-- motor_reglas_drools-api-ms-rest/
    |   |-- motor_reglas_drools-api-ms-apiclient/
    |   |-- motor_reglas_drools-api-ms-drools/
    |   `-- motor_reglas_drools-api-ms-boot/
    |-- motor_reglas_drools-comun-lib/
    |   |-- domain/
    |   |-- application/
    |   |-- adapter-jwt/
    |   |-- adapter-maco/
    |   |-- adapter-redis/
    |   |-- adapter-estructura/
    |   `-- all/
    `-- motor_reglas_drools-helm/
        |-- Chart.yaml
        |-- values.yaml
        `-- charts/
```

### Flujo funcional previsto

```text
REST
  -> Application
     -> Domain
        -> Ports
           -> Adapters
              -> Drools / Persistencia / Idempotencia / Auditoria
```

El entregable de esta tarea se centra especialmente en la capa de persistencia Oracle necesaria para soportar ese flujo.

## Aprendizajes clave

- Organizacion de entregas SQL versionadas y reversibles.
- Uso de SQL*Plus/SQLcl con variables de configuracion reutilizables.
- Diseno de DDL mantenible con comentarios, constraints, indices y grants.
- Separacion de responsabilidades entre runtime de evaluacion y gobierno tecnico de reglas.
- Modelado de trazabilidad, auditoria e idempotencia en sistemas backend.
- Criterios para no almacenar informacion sensible o snapshots completos sin una politica de retencion clara.
- Comprension de una arquitectura modular Java con dominio, aplicacion, adaptadores, REST y boot.
- Relacion entre base de datos, microservicio, reglas DMN/Drools y despliegue Helm.

## Mejoras futuras

- Ejecutar pruebas reales de instalacion y rollback en un esquema Oracle limpio.
- Confirmar con DBA los tablespaces, usuarios, roles, indices y politicas de retencion.
- Automatizar validaciones de scripts en CI.
- Incorporar pruebas de contrato para el endpoint de evaluacion cuando el contrato este cerrado.
- Implementar repositorios JPA para `CAL_*` y `MR_*`.
- Integrar auditoria tecnica y observabilidad de forma transversal.
- Evolucionar desde DMN empaquetado hacia reglas versionadas y gobernadas dinamicamente.
- Anadir capturas reales de ejecucion, validacion y estructura del proyecto en `docs/capturas/`.
- Revisar el repositorio antes de publicarlo para evitar subir binarios, dependencias internas, credenciales o informacion sensible.

## Autor

**Sergio Pavon Diaz**  
Proyecto realizado durante el periodo de practicas en empresa.
