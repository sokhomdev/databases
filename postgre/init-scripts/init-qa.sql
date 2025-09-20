-- Grant all privileges to qa_user on qa_db
GRANT ALL PRIVILEGES ON DATABASE qa_db TO qa_user;
ALTER USER qa_user WITH SUPERUSER;