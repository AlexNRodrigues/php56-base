#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PACKAGE_DIR="$ROOT_DIR/offline-package"
IMAGE_NAME="php56-base-app:latest"
ARCHIVE_NAME="php56-base-app-image.tar"
BUNDLE_NAME="php56-base-offline-bundle.tar.gz"

rm -rf "$PACKAGE_DIR"
mkdir -p "$PACKAGE_DIR"

docker image inspect "$IMAGE_NAME" >/dev/null 2>&1 || {
    echo "Imagem $IMAGE_NAME nao encontrada."
    echo "Execute: docker compose build"
    exit 1
}

docker save -o "$PACKAGE_DIR/$ARCHIVE_NAME" "$IMAGE_NAME"

cp "$ROOT_DIR/docker-compose.offline.yml" "$PACKAGE_DIR/docker-compose.yml"
cp -R "$ROOT_DIR/public" "$PACKAGE_DIR/public"

cat > "$PACKAGE_DIR/load-and-run.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

docker load -i php56-base-app-image.tar
docker compose up -d
docker compose exec -T app php /var/www/html/test_mysql.php
EOF

chmod +x "$PACKAGE_DIR/load-and-run.sh"

tar -czf "$ROOT_DIR/$BUNDLE_NAME" -C "$PACKAGE_DIR" .

echo "Pacote offline gerado em:"
echo "  $ROOT_DIR/$BUNDLE_NAME"
echo
echo "Conteudo temporario em:"
echo "  $PACKAGE_DIR"
