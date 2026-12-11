\set app_user `printenv DB_USER`
\set app_password `printenv DB_PASSWORD`
\set app_db `printenv POSTGRES_DB`
CREATE ROLE :"app_user" LOGIN PASSWORD :'app_password';
ALTER DATABASE :"app_db" OWNER TO :"app_user";
ALTER SCHEMA public OWNER TO :"app_user";
