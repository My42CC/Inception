#!/bin/sh
set -e

mkdir -p /run/mysqld
chown -R mysql:mysql /var/lib/mysql /run/mysqld

[ -d /var/lib/mysql/mysql ] || mysql_install_db --user=mysql --datadir=/var/lib/mysql

envsubst '${MYSQL_DATABASE} ${MYSQL_USER} ${MYSQL_PASSWORD}' < /mariadb.sql > /tmp/init.sql

mariadbd --user=mysql --datadir=/var/lib/mysql &
pid=$!
for i in $(seq 1 30); do
    mysqladmin ping --silent && break
    kill -0 "$pid" 2>/dev/null || { echo "mariadbd a planté"; exit 1; }
    sleep 1
done

mysql -u root < /tmp/init.sql
mysqladmin -u root shutdown
wait "$pid" || true

exec mariadbd --user=mysql --datadir=/var/lib/mysql