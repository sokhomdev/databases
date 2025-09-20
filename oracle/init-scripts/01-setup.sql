-- Wait for database to be ready
BEGIN
   DECLARE
      ready BOOLEAN := FALSE;
   BEGIN
      WHILE NOT ready LOOP
         BEGIN
            EXECUTE IMMEDIATE 'SELECT 1 FROM DUAL';
            ready := TRUE;
         EXCEPTION
            WHEN OTHERS THEN
               DBMS_LOCK.SLEEP(5);
         END;
      END LOOP;
   END;
END;
/

-- Create tablespace and user
ALTER SESSION SET CONTAINER = XEPDB1;

DECLARE
   v_count NUMBER;
BEGIN
   SELECT COUNT(*) INTO v_count FROM dba_tablespaces WHERE tablespace_name = 'APP_DATA';
   IF v_count = 0 THEN
      EXECUTE IMMEDIATE 'CREATE TABLESPACE app_data
         DATAFILE ''/opt/oracle/oradata/XE/XEPDB1/app_data.dbf'' SIZE 100M
         AUTOEXTEND ON NEXT 10M MAXSIZE UNLIMITED';
   END IF;
   
   SELECT COUNT(*) INTO v_count FROM all_users WHERE username = 'APP_USER';
   IF v_count = 0 THEN
      EXECUTE IMMEDIATE 'CREATE USER APP_USER IDENTIFIED BY oracle123
         DEFAULT TABLESPACE app_data
         TEMPORARY TABLESPACE temp
         QUOTA UNLIMITED ON app_data';
      
      EXECUTE IMMEDIATE 'GRANT CONNECT, RESOURCE, CREATE VIEW, CREATE SEQUENCE TO APP_USER';
   END IF;
END;
/