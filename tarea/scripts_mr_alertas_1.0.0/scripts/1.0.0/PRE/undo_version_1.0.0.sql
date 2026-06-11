spool 03_lanza_own_motor_reglas_alertas.undo.log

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
select to_char(sysdate, 'YYYY/MM/DD HH24:MI:SS') from dual;

PROMPT =====================================================================
PROMPT Inicio marcha atras Motor de Reglas - Alertas version 1.0.0
PROMPT =====================================================================

prompt @@./config.txt
@@./config.txt

prompt Eliminando inserts iniciales
@@./02_dml/01_inserts/drop_inserts.undo

prompt Eliminando Sequences
@@./01_ddl/01_sequences/drop_sequences.undo

prompt Eliminando Claves Foraneas
@@./01_ddl/03_fks/drop_fks.undo

prompt Eliminando Triggers
@@./01_ddl/05_triggers/drop_triggers.undo

prompt Eliminando funciones
@@./01_ddl/04_functions/drop_functions.undo

prompt Eliminando Tablas
@@./01_ddl/02_tables/drop_tables.undo

PROMPT =====================================================================
PROMPT Fin marcha atras Motor de Reglas - Alertas version 1.0.0
PROMPT =====================================================================

spool off