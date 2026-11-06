FROM debian:12

RUN apt-get update
RUN apt-get install mariadb-server -y && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/mysqld && chown -R mysql:mysql /run/mysqld
RUN touch /run/mysqld/mysqld.sock

COPY 50-server.cnf ./etc/mysql/mariadb.conf.d/50-server.cnf

RUN apt-get update && apt-get install -y gettext-base

COPY init_mariadb.sql /init_mariadb.sql
RUN chmod 777 /init_mariadb.sql

COPY init_mariadb.sh /init_mariadb.sh
RUN chmod 777 /init_mariadb.sh

EXPOSE 3306

ENTRYPOINT ["/init_mariadb.sh"]
CMD ["mysqld"]
