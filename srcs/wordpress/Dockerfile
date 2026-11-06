FROM debian:12

RUN apt-get update
RUN apt-get install php-fpm php-mysql -y
RUN apt-get install wordpress -y

RUN chown -R www-data:www-data /usr/share/wordpress /var/lib/wordpress /run/php

COPY /conf/www.conf ./etc/php/8.2/fpm/pool.d/www.conf
COPY /conf/config-localhost.php /etc/wordpress/config-localhost.php

EXPOSE 9000

CMD ["php-fpm8.2", "-F"]
