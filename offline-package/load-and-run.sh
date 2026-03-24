#!/usr/bin/env bash
set -euo pipefail

docker load -i php56-base-app-image.tar
docker compose up -d
docker compose exec -T app php /var/www/html/test_mysql.php
