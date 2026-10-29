#!/bin/sh

envsubst '${MYSQL_DATABASE} ${MYSQL_USER} ${MYSQL_PASSWORD}' \
    < init_mariadb.sql > mariadb.sql
chown mysql:mysql mariadb.sql
exec mysqld
