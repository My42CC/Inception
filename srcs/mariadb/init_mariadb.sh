#!/bin/sh

# 1. Assurer les permissions sur les répertoires système
chown -R mysql:mysql /var/lib/mysql /run/mysqld

# 2. Initialiser la base système si nécessaire
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "Initialisation du répertoire de données MariaDB..."
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi

# 3. Générer le fichier SQL pour l'init-file natif
envsubst '${MYSQL_DATABASE} ${MYSQL_USER} ${MYSQL_PASSWORD}' \
    < /mariadb.sql > /mariadb.sql
chown mysql:mysql /mariadb.sql
chmod 644 /mariadb.sql

# 4. Lancer MariaDB en tâche de fond pour s'assurer que l'injection fonctionne à 100%
echo "Démarrage de MariaDB..."
mysqld_safe --user=mysql --datadir=/var/lib/mysql --syslog=0 &

# 5. Attendre que le socket soit créé
while [ ! -S /run/mysqld/mysqld.sock ]; do
    sleep 1
done

# 6. Forcer une ré-injection manuelle au cas où l'init-file automatique a échoué silencieusement
echo "Application forcée des privilèges utilisateur..."
mysql -u root < /mariadb.sql

# 7. Conserver le conteneur actif au premier plan
echo "MariaDB est prêt et configuré."
tail -f /dev/null
