ts/

Archivos:

README_SCRIPTS.md
# README_SCRIPTS.md - Scripts Motor de Reglas / Alertas 1.0.0

**Autor:** Sergio Pavón Díaz  
**Versión scripts:** 1.0.0  
**Paquete:** `scripts_mr_alertas_1.0.0`  
**Ámbito:** scripts de base de datos Oracle para el modelo inicial del Motor de Reglas asociado al stack de Alertas.  
**Tecnología destino:** Oracle / SQL*Plus / SQLcl  
**Tipo de entrega:** creación de modelo inicial de base de datos mediante scripts versionados.  
**Resultado CNO:** se adjunta `cno_resumen.htm` como evidencia de validación automática.

---

## 1. Objetivo

Este paquete contiene los scripts necesarios para crear el modelo inicial de base de datos del Motor de Reglas / Alertas.

La entrega sigue la normativa SAS/STIC de organización de scripts por versión y separa la instalación en scripts pequeños, agrupados por responsabilidad, con dos orquestadores principales:

- `version_1.0.0.sql`: instalación de la versión.
- `undo_version_1.0.0.sql`: marcha atrás de la versión.

El objetivo es que la entrega sea trazable, revisable, ejecutable de forma ordenada y reversible en caso de error.

---

## 2. Alcance funcional

El modelo de datos se divide en dos bloques principales:

| Bloque | Propósito | Contenido principal |
| ------ | --------- | ------------------- |
| `CAL_*` | Runtime de evaluación | Evaluaciones, evidencias utilizadas, trazas de reglas, idempotencia, errores y métricas funcionales. |
| `MR_*` | Gobierno técnico de reglas | RuleSets, versiones de reglas, artefactos, validaciones, publicaciones, auditoría y asociación con tipos de alerta externos. |

Este modelo no convierte al Motor de Reglas en propietario del catálogo funcional de alertas.

Los identificadores `ALERT_TYPE_ID` y `ALERT_TYPE_VERSION` se tratan como referencias externas al CORE de Alertas.

---

## 3. Fuera de alcance

Esta entrega no incluye:

- Catálogo funcional completo de tipos de alerta.
- Tablas propias del CORE de Alertas.
- Gestión de ciclo de vida completo de alertas finales.
- Estado leído/gestionado por profesional o usuario.
- BFF, UI, EAP, GEV, CCA u otros componentes externos.
- Lógica Java, endpoints REST o entidades JPA.
- Reglas funcionales definitivas no confirmadas por el equipo.
- Cargas iniciales de datos funcionales.

---

## 4. Estructura de directorios

La estructura del paquete es:

```text
scripts_mr_alertas_1.0.0/
├── README_SCRIPTS.md
├── cno_resumen.htm
└── scripts/
    └── 1.0.0/
        └── PRE/
            ├── config.txt
            ├── version_1.0.0.sql
            ├── undo_version_1.0.0.sql
            ├── 01_ddl/
            │   ├── 01_sequences/
            │   │   ├── 000_no_sequences.sql
            │   │   └── drop_sequences.undo
            │   ├── 02_tables/
            │   │   ├── 001_mr_rule_artifact.sql
            │   │   ├── 002_mr_rule_set.sql
            │   │   ├── 003_mr_rule_set_version.sql
            │   │   ├── 004_cal_evaluation.sql
            │   │   ├── 005_cal_evaluation_evidence.sql
            │   │   ├── 006_cal_rule_execution_trace.sql
            │   │   ├── 007_cal_idempotency.sql
            │   │   ├── 008_mr_rule_validation.sql
            │   │   ├── 009_mr_rule_audit_log.sql
            │   │   ├── 010_mr_alert_type_rule_binding.sql
            │   │   └── drop_tables.undo
            │   ├── 03_fks/
            │   │   ├── 001_mr_rule_set_version_fks.sql
            │   │   ├── 002_cal_evaluation_fks.sql
            │   │   ├── 003_cal_evaluation_evidence_fks.sql
            │   │   ├── 004_cal_rule_execution_trace_fks.sql
            │   │   ├── 005_cal_idempotency_fks.sql
            │   │   ├── 006_mr_rule_validation_fks.sql
            │   │   ├── 007_mr_alert_type_rule_binding_fks.sql
            │   │   └── drop_fks.undo
            │   ├── 04_functions/
            │   │   ├── 000_no_functions.sql
            │   │   └── drop_functions.undo
            │   └── 05_triggers/
            │       ├── 000_no_triggers.sql
            │       └── drop_triggers.undo
            └── 02_dml/
                └── 01_inserts/
                    ├── 000_no_inserts.sql
                    └── drop_inserts.undo
```

---

## 5. Ficheros principales

| Fichero | Uso |
| ------- | --- |
| `scripts/1.0.0/PRE/config.txt` | Define variables reutilizables de usuario, rol y tablespaces. |
| `scripts/1.0.0/PRE/version_1.0.0.sql` | Orquestador principal de instalación de la versión. |
| `scripts/1.0.0/PRE/undo_version_1.0.0.sql` | Orquestador principal de marcha atrás. |
| `scripts/1.0.0/PRE/01_ddl/01_sequences/000_no_sequences.sql` | Documenta que no se crean secuencias en esta versión. |
| `scripts/1.0.0/PRE/01_ddl/02_tables/*.sql` | Scripts de creación de tablas, comentarios, PKs, checks, índices y grants. |
| `scripts/1.0.0/PRE/01_ddl/03_fks/*.sql` | Scripts de creación de claves foráneas. |
| `scripts/1.0.0/PRE/01_ddl/04_functions/000_no_functions.sql` | Documenta que no se crean funciones PL/SQL en esta versión. |
| `scripts/1.0.0/PRE/01_ddl/05_triggers/000_no_triggers.sql` | Documenta que no se crean triggers en esta versión. |
| `scripts/1.0.0/PRE/02_dml/01_inserts/000_no_inserts.sql` | Documenta que no se insertan datos iniciales funcionales en esta versión. |
| `*.undo` | Scripts de marcha atrás por bloque. |
| `cno_resumen.htm` | Resultado de validación automática CNO. |

---

## 6. Variables de configuración

El fichero `config.txt` del paquete implementado contiene:

```sql
-- set tablespaces and datafiles
define DATA_TABLESPACE = DATA_MOTOR_REGLAS
define IDX_TABLESPACE = IDX_MOTOR_REGLAS

-- set users and roles
define OWN_USER = OWN_DEMRMSC
define APP_USER = OWN_DEMRMSC
define APP_ROLE = OWN_DEMRMSC
```

| Variable | Descripción | Valor actual en el paquete |
| -------- | ----------- | -------------------------- |
| `DATA_TABLESPACE` | Tablespace para datos. | `DATA_MOTOR_REGLAS` |
| `IDX_TABLESPACE` | Tablespace para índices. | `IDX_MOTOR_REGLAS` |
| `OWN_USER` | Usuario propietario del esquema. | `OWN_DEMRMSC` |
| `APP_USER` | Usuario de aplicación. | `OWN_DEMRMSC` |
| `APP_ROLE` | Rol/usuario que recibirá permisos sobre los objetos. | `OWN_DEMRMSC` |

Los valores actuales siguen la indicación de usar un identificador genérico mientras no esté cerrado el schema definitivo. Deben confirmarse con DBA/equipo antes de ejecutar en un entorno real.

---

## 7. Instalación

Para instalar la versión, conectarse con el usuario propietario o con un usuario con permisos suficientes y situarse en:

```text
scripts/1.0.0/PRE
```

Ejecutar:

```sql
@version_1.0.0.sql
```

No es necesario ejecutar `config.txt` por separado, ya que el orquestador lo carga internamente:

```sql
@@./config.txt
```

---

## 8. Orden de ejecución de instalación

El orquestador `version_1.0.0.sql` implementado sigue este orden:

1. Configuración de sesión SQL*Plus/SQLcl.
2. Carga de `config.txt`.
3. Secuencias.
4. Tablas.
5. Funciones.
6. Triggers.
7. Inserts DML.
8. Claves foráneas.
9. `COMMIT`.
10. Cierre de `spool`.

Orden aplicado:

```text
01_sequences
02_tables
04_functions
05_triggers
02_dml/01_inserts
03_fks
```

Este orden replica el patrón observado en el ZIP de referencia usado como modelo.

---

## 9. Marcha atrás

Para desinstalar o revertir la versión, situarse en:

```text
scripts/1.0.0/PRE
```

Ejecutar:

```sql
@undo_version_1.0.0.sql
```

El `undo_version_1.0.0.sql` implementado ejecuta:

1. Undo de inserts iniciales.
2. Undo de secuencias.
3. Eliminación de claves foráneas.
4. Undo de triggers.
5. Undo de funciones.
6. Eliminación de tablas.

---

## 10. Spool y logs de ejecución

Los orquestadores principales usan `spool` para generar logs durante la ejecución:

```sql
spool 01_lanza_own_motor_reglas_alertas.sql.log
spool 03_lanza_own_motor_reglas_alertas.undo.log
```

Estos ficheros `.log` no se crean manualmente ni se versionan como scripts fuente. Se generan automáticamente durante la ejecución de `version_1.0.0.sql` y `undo_version_1.0.0.sql`.

---

## 11. Tablas creadas

### Bloque `CAL_*`

| Tabla | Descripción |
| ----- | ----------- |
| `CAL_EVALUATION` | Cabecera de una evaluación ejecutada por el motor. |
| `CAL_EVALUATION_EVIDENCE` | Evidencias o recursos usados durante una evaluación. |
| `CAL_RULE_EXECUTION_TRACE` | Trazabilidad de ejecución de reglas individuales. |
| `CAL_IDEMPOTENCY` | Control de idempotencia para evitar reprocesos duplicados. |

### Bloque `MR_*`

| Tabla | Descripción |
| ----- | ----------- |
| `MR_RULE_ARTIFACT` | Artefactos técnicos de reglas ejecutables: DMN, JSON, tablas de decisión, expresiones FEEL o referencias classpath. |
| `MR_RULE_SET` | Conjunto técnico de reglas asociado a un tipo de alerta externo. |
| `MR_RULE_SET_VERSION` | Versionado inmutable de un RuleSet ejecutable. |
| `MR_RULE_VALIDATION` | Validaciones técnicas realizadas sobre versiones de reglas. |
| `MR_RULE_AUDIT_LOG` | Auditoría de cambios sobre reglas, versiones, artefactos y bindings. |
| `MR_ALERT_TYPE_RULE_BINDING` | Asociación técnica entre `ALERT_TYPE_ID / ALERT_TYPE_VERSION` externos del CORE y `RULE_SET_ID / RULE_SET_VERSION` propios del motor. |

---

## 12. Relaciones principales

| Tabla hija | Tabla padre | Relación |
| ---------- | ----------- | -------- |
| `MR_RULE_SET_VERSION` | `MR_RULE_SET` | Una versión pertenece a un RuleSet. |
| `MR_RULE_SET_VERSION` | `MR_RULE_ARTIFACT` | Una versión puede referenciar un artefacto técnico. |
| `CAL_EVALUATION` | `MR_RULE_SET_VERSION` | Una evaluación puede registrar la versión de reglas usada. |
| `CAL_EVALUATION_EVIDENCE` | `CAL_EVALUATION` | Una evaluación puede tener varias evidencias. |
| `CAL_RULE_EXECUTION_TRACE` | `CAL_EVALUATION` | Una evaluación puede tener varias trazas de reglas. |
| `CAL_IDEMPOTENCY` | `CAL_EVALUATION` | Una clave de idempotencia puede asociarse a una evaluación. |
| `MR_RULE_VALIDATION` | `MR_RULE_SET_VERSION` | Una versión de reglas puede tener varias validaciones. |
| `MR_ALERT_TYPE_RULE_BINDING` | `MR_RULE_SET_VERSION` | Un binding apunta a una versión técnica de reglas. |

No se define FK hacia el catálogo funcional de tipos de alerta porque ese catálogo pertenece al CORE de Alertas.

---

## 13. Convenciones de desarrollo

### Convención física

- Tablas y columnas en inglés.
- Formato `UPPER_SNAKE_CASE`.
- Prefijo `CAL_` para objetos de runtime de evaluación.
- Prefijo `MR_` para objetos de gobierno técnico de reglas.
- No mezclar español e inglés en nombres físicos.

### Patrón para scripts de tabla

Cada script de tabla sigue este patrón general:

1. `CREATE TABLE`.
2. `TABLESPACE &DATA_TABLESPACE`.
3. `LOGGING`.
4. `NOPARALLEL`.
5. `COMMENT ON TABLE`.
6. `COMMENT ON COLUMN` para las columnas.
7. Índices normales.
8. Índice único para clave primaria.
9. `ALTER TABLE ... ADD PRIMARY KEY ... USING INDEX`.
10. `CHECK constraints`, si aplican.
11. `GRANT DELETE, INSERT, SELECT, UPDATE` al rol/usuario de aplicación.

Los scripts de tabla no usan `PROMPT` interno, siguiendo el patrón observado en el ZIP de referencia.

---

## 14. Nomenclatura de constraints e índices

Se usan alias cortos para evitar nombres excesivamente largos:

| Alias | Tabla |
| ----- | ----- |
| `MRA` | `MR_RULE_ARTIFACT` |
| `MRS` | `MR_RULE_SET` |
| `MRV` | `MR_RULE_SET_VERSION` |
| `CEV` | `CAL_EVALUATION` |
| `CEE` | `CAL_EVALUATION_EVIDENCE` |
| `CRT` | `CAL_RULE_EXECUTION_TRACE` |
| `CID` | `CAL_IDEMPOTENCY` |
| `MRVL` | `MR_RULE_VALIDATION` |
| `MAL` | `MR_RULE_AUDIT_LOG` |
| `MAB` | `MR_ALERT_TYPE_RULE_BINDING` |

Patrones usados:

| Elemento | Patrón |
| -------- | ------ |
| Primary key | `<ALIAS>_PK` |
| Índice de PK | `<ALIAS>_IDX_PK` o `<ALIAS>_IDX_PK_ID` |
| Not null | `<ALIAS>_NN_<CAMPO>` |
| Check | `<ALIAS>_CK_<CAMPO>` |
| Foreign key | `<ALIAS>_FK_<DESTINO>` |
| Índice normal | `<ALIAS>_IDX_<CAMPO>` |

---

## 15. Secuencias

En la versión `1.0.0` no se crean secuencias.

Motivo: los identificadores principales se definen como `VARCHAR2` y serán generados por la aplicación, contrato externo o claves funcionales.

Ejemplos:

- `EVALUATION_ID`
- `RULE_SET_ID`
- `ARTIFACT_ID`
- `TRACE_ID`
- `AUDIT_ID`
- `IDEMPOTENCY_KEY`

---

## 16. Funciones y triggers

En la versión `1.0.0` no se crean funciones PL/SQL ni triggers.

La lógica de evaluación, idempotencia, auditoría funcional, generación de identificadores y timestamps de negocio se gestionará desde la aplicación Java o desde procesos de carga controlados.

Se mantienen las carpetas `04_functions` y `05_triggers` por compatibilidad con la estructura del ZIP de referencia y para evitar carpetas vacías.

---

## 17. DML inicial

En la versión `1.0.0` no se insertan datos funcionales iniciales.

Motivo: los tipos de alerta, reglas iniciales, evidencias requeridas y contrato definitivo deben ser confirmados por el equipo funcional/técnico correspondiente.

Se incluye:

```text
02_dml/01_inserts/000_no_inserts.sql
02_dml/01_inserts/drop_inserts.undo
```

para mantener el flujo de ejecución DML sin introducir datos no confirmados.

---

## 18. Validación CNO

Se ha ejecutado la herramienta CNO sobre los scripts de base de datos de la versión `1.0.0`.

El fichero `cno_resumen.htm` muestra que la evaluación se realizó sobre los scripts principales de la entrega, incluyendo:

- `version_1.0.0.sql`
- `undo_version_1.0.0.sql`
- `config.txt`
- scripts de tablas `001` a `010`
- scripts de claves foráneas
- scripts `.undo`
- scripts informativos de sequences, functions, triggers e inserts

El resultado mostrado en el resumen CNO indica las normas evaluadas como `Cumplida`, con `NumVeces = 0`.

El fichero `cno_resumen.htm` se adjunta como evidencia de validación automática.

Importante: la validación CNO no sustituye la revisión funcional, la revisión DBA ni una prueba real de ejecución SQL*Plus/Oracle.

---

## 19. Validaciones recomendadas antes de instalar

Antes de entregar o desplegar, revisar:

1. Todos los scripts referenciados por `version_1.0.0.sql` existen.
2. Todos los scripts referenciados por `undo_version_1.0.0.sql` existen.
3. La instalación se ejecuta correctamente en un esquema limpio.
4. El rollback elimina los objetos creados sin dejar residuos.
5. Las tablas incluyen comentarios de tabla y columna.
6. Las PKs, FKs, checks e índices siguen la nomenclatura definida.
7. Los permisos se conceden al rol/usuario de aplicación correspondiente.
8. No existen valores de entorno hardcodeados fuera de `config.txt`.
9. El resultado CNO se adjunta como evidencia.
10. DBA/equipo confirma los valores reales de entorno.
11. Se realiza una prueba de ejecución real porque CNO puede no detectar errores sintácticos de sustitución de variables o erratas en sentencias SQL.

---

## 20. Pendientes de revisar con DBA/equipo

### 20.1 Valores de entorno

Confirmar valores definitivos de:

| Variable | Valor actual | Revisión requerida |
| -------- | ------------ | ------------------ |
| `OWN_USER` | `OWN_DEMRMSC` | Confirmar si será schema definitivo o placeholder. |
| `APP_USER` | `OWN_DEMRMSC` | Confirmar si debe existir usuario de aplicación separado. |
| `APP_ROLE` | `OWN_DEMRMSC` | Confirmar si debe usarse rol real o usuario genérico temporal. |
| `DATA_TABLESPACE` | `DATA_MOTOR_REGLAS` | Confirmar tablespace real de datos. |
| `IDX_TABLESPACE` | `IDX_MOTOR_REGLAS` | Confirmar tablespace real de índices. |

### 20.2 Correcciones técnicas detectadas al revisar el ZIP

Aunque CNO aparece sin incumplimientos, al revisar los scripts del ZIP se han detectado puntos que deben corregirse o confirmarse antes de una ejecución real en Oracle:

| Archivo | Tabla / objeto | Punto a revisar |
| ------- | -------------- | --------------- |
| `01_ddl/02_tables/001_mr_rule_artifact.sql` | `MR_RULE_ARTIFACT` | Hay referencias `ALTER TABLE $OWN_USER..MR_RULE_ARTIFACT`; deben revisarse porque el patrón correcto de sustitución SQL*Plus es `&OWN_USER..MR_RULE_ARTIFACT`. |
| `01_ddl/02_tables/002_mr_rule_set.sql` | `MR_RULE_SET` | Hay referencia `ALTER TABLE $OWN_USER..MR_RULE_SET`; debe revisarse porque el patrón correcto es `&OWN_USER..MR_RULE_SET`. |
| `01_ddl/02_tables/002_mr_rule_set.sql` | `MR_RULE_SET` | La sentencia `GRANT DELETE, INSERT, SELECT. UPDATE ON MR_RULE_SET TO &APP_ROLE;` contiene un punto entre `SELECT` y `UPDATE`; debería revisarse/corregirse a `GRANT DELETE, INSERT, SELECT, UPDATE ON MR_RULE_SET TO &APP_ROLE;`. |
| `01_ddl/02_tables/003_mr_rule_set_version.sql` | `MR_RULE_SET_VERSION` | No aparece `CREATED_AT` / `CREATED_BY`, aunque el diseño funcional inicial los contemplaba. Confirmar si se mantienen fuera del alcance o se añaden. |
| `01_ddl/02_tables/003_mr_rule_set_version.sql` | `MR_RULE_SET_VERSION` | No aparece `CONFIG_MODEL_ID`, aunque se había considerado en el diseño inicial. Confirmar si aplica. |
| `01_ddl/02_tables/003_mr_rule_set_version.sql` | `MR_RULE_SET_VERSION` | La constraint `MRV_NN_ALERT_TYPE_IDE` parece tener sufijo `IDE`; confirmar si es intencionado o debe ser `MRV_NN_ALERT_TYPE_ID`. |
| `01_ddl/02_tables/003_mr_rule_set_version.sql` | `MR_RULE_SET_VERSION` | Falta `GRANT DELETE, INSERT, SELECT, UPDATE` si se quiere mantener el mismo patrón de permisos que el resto de tablas. |
| `01_ddl/02_tables/007_cal_idempotency.sql` | `CAL_IDEMPOTENCY` | Falta `GRANT DELETE, INSERT, SELECT, UPDATE` si se quiere mantener el mismo patrón de permisos que el resto de tablas. |
| `01_ddl/02_tables/007_cal_idempotency.sql` | `CAL_IDEMPOTENCY` | No aparece check `CID_CK_SEEN_DATES` sobre `LAST_SEEN_AT >= FIRST_SEEN_AT`, aunque fue definido en el diseño propuesto. Confirmar si se añade o se valida desde aplicación. |

### 20.3 Revisión de índices

Revisar con DBA la conveniencia de índices sobre columnas de baja cardinalidad:

| Tabla | Índice | Columna |
| ----- | ------ | ------- |
| `MR_RULE_SET` | `MRS_IDX_STATUS` | `STATUS` |
| `MR_RULE_SET_VERSION` | `MRV_IDX_STATUS` | `VALIDATION_STATUS` |
| `CAL_EVALUATION` | `CEV_IDX_STATUS` | `STATUS` |
| `CAL_RULE_EXECUTION_TRACE` | `CRT_IDX_MATCHED` | `MATCHED` |
| `CAL_IDEMPOTENCY` | `CID_IDX_STATUS` | `STATUS` |
| `MR_RULE_VALIDATION` | `MRVL_IDX_STATUS` | `STATUS` |
| `MR_RULE_AUDIT_LOG` | `MAL_IDX_ACTION` | `ACTION` |
| `MR_ALERT_TYPE_RULE_BINDING` | `MAB_IDX_SOURCE` | `SOURCE` |

### 20.4 Revisión de tipos `CLOB` y snapshots JSON

Confirmar política de retención, minimización y seguridad para columnas `CLOB` que almacenan JSON o contenido de reglas:

| Tabla | Columnas a revisar |
| ----- | ------------------ |
| `MR_RULE_ARTIFACT` | `CONTENT` |
| `MR_RULE_SET_VERSION` | `PARAMETERS_JSON` |
| `CAL_EVALUATION` | `REQUEST_SNAPSHOT_JSON`, `RESPONSE_SNAPSHOT_JSON` |
| `CAL_EVALUATION_EVIDENCE` | `RESOURCE_SNAPSHOT_JSON` |
| `CAL_RULE_EXECUTION_TRACE` | `INPUT_EXTRACT_JSON`, `OUTPUT_EXTRACT_JSON`, `MESSAGES_JSON` |
| `MR_RULE_VALIDATION` | `MESSAGES_JSON` |
| `MR_RULE_AUDIT_LOG` | `OLD_VALUE_JSON`, `NEW_VALUE_JSON` |

### 20.5 Revisión funcional pendiente

Confirmar con el equipo funcional/técnico:

- Tipos de alerta iniciales.
- Reglas definitivas.
- Evidencias requeridas.
- Contrato final con CORE/OTI.
- Semántica final de resultados `CREAR`, `ACTUALIZAR`, `CERRAR`, `SIN_CAMBIOS`, `NO_ALERTA`.
- Si `ALERT_TYPE_VERSION` debe ser obligatorio o nullable en `MR_ALERT_TYPE_RULE_BINDING`.
- Si se mantiene DDL directo como en el ZIP de referencia o si se requiere mayor idempotencia mediante comprobaciones de existencia.
- Nombre definitivo de logs `spool`.
- Si se mantiene la prueba de caracteres con acentos en el orquestador.
- Si `ddl_lock_timeout = 300` es el valor corporativo esperado.

---

## 21. Mantenimiento

Para nuevas versiones:

1. Crear una carpeta nueva bajo `scripts/<version>/PRE`.
2. Mantener un orquestador de instalación y otro de undo por versión.
3. No modificar scripts ya entregados salvo corrección controlada.
4. Documentar cualquier cambio de estructura, dependencias o criterio de ejecución.
5. Probar instalación y rollback en un entorno limpio antes de promover la entrega.
6. Ejecutar CNO sobre los scripts actualizados.
7. Adjuntar el resultado CNO correspondiente a la nueva entrega.
8. Actualizar este README si cambian tablas, relaciones, variables, orden de ejecución o criterios de rollback.