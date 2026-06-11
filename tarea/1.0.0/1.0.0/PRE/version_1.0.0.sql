spool 01_lanza_own_autorizador.sql.log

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

prompt @@./config.txt
@@./config.txt

prompt Creando Sequences

@@./01_ddl/01_sequences/001_autorizacion_seq.sql
@@./01_ddl/01_sequences/002_grupo_funcional_seq.sql
@@./01_ddl/01_sequences/003_historico_autorizacion_seq.sql
@@./01_ddl/01_sequences/004_permisos_autorizacion_seq.sql
@@./01_ddl/01_sequences/005_persona_seq.sql
@@./01_ddl/01_sequences/006_subgrupo_funcional_seq.sql
@@./01_ddl/01_sequences/007_configuracion_seq.sql
@@./01_ddl/01_sequences/008_estados_autorizacion_seq.sql
@@./01_ddl/01_sequences/009_registro_saga_seq.sql

prompt Creando Tablas

@@./01_ddl/02_tables/001_autorizacion.sql
@@./01_ddl/02_tables/002_estados_autorizacion.sql
@@./01_ddl/02_tables/003_estados_genericos.sql
@@./01_ddl/02_tables/004_grupo_funcional.sql
@@./01_ddl/02_tables/005_historico_autorizacion.sql
@@./01_ddl/02_tables/006_permisos_autorizacion.sql
@@./01_ddl/02_tables/007_persona.sql
@@./01_ddl/02_tables/008_subgrupo_funcional.sql
@@./01_ddl/02_tables/009_configuracion.sql
@@./01_ddl/02_tables/010_public_key.sql
@@./01_ddl/02_tables/011_error_avisas.sql
@@./01_ddl/02_tables/012_registro_saga.sql

prompt Creando funciones
@@./01_ddl/04_functions/001_normalizar_texto.sql

prompt Creando Triggers
@@./01_ddl/05_triggers/001_trg_per_normaliza_nombre_identificador.sql

prompt Insertando datos

@@./02_dml/01_inserts/001_estados_autorizacion_ins.sql
@@./02_dml/01_inserts/002_estados_genericos_ins.sql
@@./02_dml/01_inserts/003_persona_ins.sql
@@./02_dml/01_inserts/004_grupo_funcional_ins.sql
@@./02_dml/01_inserts/005_subgrupo_funcional_ins.sql
@@./02_dml/01_inserts/006_configuracion_ins.sql

prompt Creando Claves Foraneas

@@./01_ddl/03_fks/001_aut_fks.sql
@@./01_ddl/03_fks/002_eau_fks.sql
@@./01_ddl/03_fks/003_gru_fks.sql
@@./01_ddl/03_fks/004_hau_fks.sql
@@./01_ddl/03_fks/005_pau_fks.sql
@@./01_ddl/03_fks/006_per_fks.sql
@@./01_ddl/03_fks/007_sub_fks.sql
@@./01_ddl/03_fks/008_conf_fks.sql
@@./01_ddl/03_fks/009_rsa_fks.sql

COMMIT;

spool off