#!/bin/bash

set -euo pipefail

until mariadb-admin ping -h mariadb -u root -p"${MYSQL_PASSWORD}" --silent; do
    sleep 3
done

DB_NAME="${MYSQL_DATABASE}"
DB_USER="${MYSQL_USER}"
DB_PASSWORD="${MYSQL_PASSWORD}"
DB_HOST="${DB_HOST:-mariadb}"
CONFIGURED="${WP_PATH}/.wp-configured"

if [ ! -f "${CONFIGURED}" ]; then
	cp "${WP_PATH}/wp-config-sample.php" "${WP_PATH}/wp-config.php"
	sed -i "s/database_name_here/${DB_NAME}/" "${WP_PATH}/wp-config.php"
	sed -i "s/username_here/${DB_USER}/"      "${WP_PATH}/wp-config.php"
	sed -i "s/password_here/${DB_PASSWORD}/"  "${WP_PATH}/wp-config.php"
	sed -i "s/localhost/${DB_HOST}/"          "${WP_PATH}/wp-config.php"

	for key in AUTH_KEY SECURE_AUTH_KEY LOGGED_IN_KEY NONCE_KEY \
	           AUTH_SALT SECURE_AUTH_SALT LOGGED_IN_SALT NONCE_SALT; do
		value=$(head -c 48 /dev/urandom | base64 | tr -d '/+=\n')
		sed -i "s/define( '${key}',.*/define( '${key}', '${value}' );/" "${WP_PATH}/wp-config.php"
	done

	chown -R www-data:www-data "${WP_PATH}"
	chmod 640 "${WP_PATH}/wp-config.php"
	touch "${CONFIGURED}"
fi

wp core install --allow-root --url="${WP_URL}" \
	--path=/usr/share/wordpress \
	--title="${WP_TITLE}" \
	--admin_user="${WP_ADMIN_USER}" \
	--admin_password="${WP_ADMIN_PASSWORD}" \
	--admin_email="${WP_ADMIN_EMAIL}" \
	--locale="${WP_LANGUAGE}"

exec "$@"