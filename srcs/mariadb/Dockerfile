FROM debian:12

RUN apt-get update
RUN apt-get install mariadb-server -y && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /run/mysqld && chown -R mysql:mysql /run/mysqld

COPY 50-server.cnf ./etc/mysql/mariadb.conf.d/50-server.cnf

COPY mariadb.sql /mariadb.sql
RUN chown mysql:mysql /mariadb.sql

EXPOSE 3306

ENTRYPOINT ["init_mariadb.sh"]
CMD ["mysqld"]
