spool 03_lanza_own_autorizador.undo.log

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

prompt @@./config.txt
@@./config.txt

@@./01_ddl/01_sequences/drop_sequences.undo
@@./01_ddl/03_fks/drop_fks.undo
@@./01_ddl/05_triggers/drop_triggers.undo
@@./01_ddl/04_functions/drop_functions.undo
@@./01_ddl/02_tables/drop_tables.undo

spool off