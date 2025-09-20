-- Grant all privileges to dev_user on dev_db
GRANT ALL PRIVILEGES ON DATABASE dev_db TO dev_user;
ALTER USER dev_user WITH SUPERUSER;