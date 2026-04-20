#!/bin/bash
set -e

apt update -y
apt install -y apache2 php php-mysql libapache2-mod-php mariadb-server wget tar

systemctl enable apache2
systemctl start apache2

systemctl enable mariadb
systemctl start mariadb

mysql -e "CREATE DATABASE wordpress;"
mysql -e "CREATE USER 'wpuser'@'localhost' IDENTIFIED BY 'StrongPassword123!';"
mysql -e "GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'localhost';"
mysql -e "FLUSH PRIVILEGES;"

cd /tmp
wget https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz

rm -rf /var/www/html/*
cp -r wordpress/* /var/www/html/

cp /var/www/html/wp-config-sample.php /var/www/html/wp-config.php

sed -i "s/database_name_here/wordpress/" /var/www/html/wp-config.php
sed -i "s/username_here/wpuser/" /var/www/html/wp-config.php
sed -i "s/password_here/StrongPassword123!/" /var/www/html/wp-config.php

chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

systemctl restart apache2
