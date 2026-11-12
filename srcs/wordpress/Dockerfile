FROM debian:12

RUN apt-get update
RUN apt-get install php-fpm php-mysql -y
RUN apt-get install wordpress -y

RUN apt-get update && apt-get install -y \
    curl \
    php-cli \
    && rm -rf /var/lib/apt/lists/*

RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar;
RUN chmod +x wp-cli.phar;
RUN mv wp-cli.phar /usr/local/bin/wp;

RUN chown -R www-data:www-data /usr/share/wordpress /var/lib/wordpress /run/php

COPY /conf/www.conf ./etc/php/8.2/fpm/pool.d/www.conf
COPY /conf/config-localhost.php /etc/wordpress/config-localhost.php

COPY conf/setup.sh /usr/local/bin/setup.sh
RUN chmod +x /usr/local/bin/setup.sh

EXPOSE 9000
ENTRYPOINT ["/usr/local/bin/setup.sh"]
CMD ["php-fpm8.2", "-F"]