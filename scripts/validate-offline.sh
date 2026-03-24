#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$ROOT_DIR/offline-package"
docker load -i php56-base-app-image.tar >/dev/null
docker compose run --rm --no-deps app php /var/www/html/test_mysql.php
