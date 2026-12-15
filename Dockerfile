FROM mysql:8.4

VOLUME /var/lib/mysql

ENV MYSQL_ROOT_PASSWORD=secret
ENV MYSQL_DATABASE=app_db
ENV MYSQL_USER=app_user
ENV MYSQL_PASSWORD=app_password


COPY schema.sql /docker-entrypoint-initdb.d/01-schema.sql
COPY test.sql /docker-entrypoint-initdb.d/02-test.sql

EXPOSE 3306

