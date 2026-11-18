#!/bin/bash

set -euo pipefail

until mariadb -h mariadb -u "${MYSQL_USER}" -p"${MYSQL_PASSWORD}" -e "SELECT 1" >/dev/null 2>&1; do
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

until wp db check --allow-root --path=/usr/share/wordpress >/dev/null 2>&1; do
    echo "Waiting for MariaDB..."
    sleep 2
done

if ! wp core is-installed --allow-root --path=/usr/share/wordpress; then
	wp core install --allow-root \
		--url="${WP_URL}" \
		--path=/usr/share/wordpress \
		--title="${WP_TITLE}" \
		--admin_user="${WP_ADMIN_USER}" \
		--admin_password="${WP_ADMIN_PASSWORD}" \
		--admin_email="${WP_ADMIN_EMAIL}" \
		--locale="${WP_LANGUAGE}"
fi

if ! wp user get "${WP_USER}" "${WP_USER_EMAIL}" --allow-root --path=/usr/share/wordpress >/dev/null 2>&1 \
&& ! wp user get "${WP_USER_EMAIL}" --allow-root --path=/usr/share/wordpress >/dev/null 2>&1; then
	wp user create "${WP_USER}" "${WP_USER_EMAIL}" \
		--user_pass="${WP_PASSWORD}" \
		--role=author \
		--allow-root \
		--path=/usr/share/wordpress
fi

exec "$@"