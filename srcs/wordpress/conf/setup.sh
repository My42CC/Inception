#!/bin/sh

set -euo pipefail #Avoid to crash if there is a failure

WP_PATH=/usr/share/wordpress
DB_NAME="${MYSQL_DATABASE}"
DB_USER=user
DB_PASSWORD="${MYSQL_PASSWORD}"
DB_HOST=mariadb
DB_CHARSET=utf8mb4
DB_COLLATE=''

if [ ! -f /usr/share/wordpress/.wp-configured ]; then
	cp "/usr/share/wordpress/wp-config-sample.php" "/usr/share/wordpress/wp-config.php"
	sed -i "s/database_name_here/${DB_NAME}/" "${WP_PATH}/wp-config.php"
	sed -i "s/username_here/${DB_USER}/"      "${WP_PATH}/wp-config.php"
	sed -i "s/password_here/${DB_PASSWORD}/"  "${WP_PATH}/wp-config.php"
	sed -i "s/localhost/${DB_HOST}/"          "${WP_PATH}/wp-config.php"

	for key in AUTH_KEY SECURE_AUTH_KEY LOGGED_IN_KEY NONCE_KEY \
               AUTH_SALT SECURE_AUTH_SALT LOGGED_IN_SALT NONCE_SALT; do
        value=$(head -c 48 /dev/urandom | base64 | tr -d '/+=\n')
        sed -i "s/define( '${key}',.*/define( '${key}', '${value}' );/" "/usr/share/wordpress/wp-config.php"
    done

	chown -R www-data:www-data "${WP_PATH}"
	chmod 640 "${WP_PATH}/wp-config.php"
fi

exec php-fpm8.2 -F
