spool 01_lanza_own_motor_reglas_alertas.sql.log

set echo on
set time on
set timing on
set trimspool on
set linesize 2000
set pagesize 0
set sqlblanklines on
set serveroutput on
ALTER SESSION SET ddl_lock_timeout = 300;
show user
select * from global_name;
select to_char(sysdate, 'YYYY/MM/DD HH24:MI:SS'), 'áéíóúñÝÉÝÓÚÑ' from dual;
set verify off

PROMPT =====================================================================
PROMPT Inicio instalacion Motor de Reglas - Alertas version 1.0.0
PROMPT =====================================================================

prompt @@./config.txt
@@./config.txt

prompt Creando Sequences
prompt ---------------------------------------------------------------------
@@./01_ddl/01_sequences/000_no_sequences.sql

prompt Creando Tablas
prompt ---------------------------------------------------------------------

@@./01_ddl/02_tables/001_mr_rule_artifact.sql
@@./01_ddl/02_tables/002_mr_rule_set.sql
@@./01_ddl/02_tables/003_mr_rule_set_version.sql
@@./01_ddl/02_tables/004_cal_evaluation.sql
@@./01_ddl/02_tables/005_cal_evaluation_evidence.sql
@@./01_ddl/02_tables/006_cal_rule_execution_trace.sql
@@./01_ddl/02_tables/007_cal_idempotency.sql
@@./01_ddl/02_tables/008_mr_rule_validation.sql
@@./01_ddl/02_tables/009_mr_rule_audit_log.sql
@@./01_ddl/02_tables/010_mr_alert_type_rule_binding.sql



prompt Creando funciones
prompt ---------------------------------------------------------------------
@@./01_ddl/04_functions/000_no_functions.sql

prompt Creando Triggers
prompt ---------------------------------------------------------------------
@@./01_ddl/05_triggers/000_no_triggers.sql

prompt Insertando datos
prompt ---------------------------------------------------------------------
@@./02_dml/01_inserts/000_no_inserts.sql

prompt Creando Claves Foraneas
prompt ---------------------------------------------------------------------

@@./01_ddl/03_fks/001_mr_rule_set_version_fks.sql
@@./01_ddl/03_fks/002_cal_evaluation_fks.sql
@@./01_ddl/03_fks/003_cal_evaluation_evidence_fks.sql
@@./01_ddl/03_fks/004_cal_rule_execution_trace_fks.sql
@@./01_ddl/03_fks/005_cal_idempotency_fks.sql
@@./01_ddl/03_fks/006_mr_rule_validation_fks.sql
@@./01_ddl/03_fks/007_mr_alert_type_rule_binding_fks.sql

COMMIT;

PROMPT =====================================================================
PROMPT Fin instalacion Motor de Reglas - Alertas version 1.0.0
PROMPT =====================================================================

spool off