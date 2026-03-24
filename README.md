# PHP 5.6 Base

Base mínima de aplicação em PHP 5.6 rodando com Docker e com suporte obrigatório à função `mysql_connect()`.

## Requisitos

- Docker
- Docker Compose

## Subir o ambiente

```bash
docker compose up --build
```

A aplicação ficará disponível em:

- http://localhost:8080

## Validar `mysql_connect()`

No navegador:

- http://localhost:8080/test_mysql.php

Ou via terminal:

```bash
docker compose exec app php /var/www/html/test_mysql.php
```

## Pacote Offline

Para gerar uma versao transferivel para outra maquina sem internet:

```bash
./scripts/package-offline.sh
```

Isso gera o arquivo:

- `php56-base-offline-bundle.tar.gz`

Conteudo do pacote:

- `php56-base-app-image.tar`: imagem Docker ja buildada
- `docker-compose.yml`: compose offline sem `build`
- `public/`: codigo da aplicacao
- `load-and-run.sh`: carrega a imagem e sobe o container

Na maquina sem internet:

```bash
tar -xzf php56-base-offline-bundle.tar.gz
cd offline-package
./load-and-run.sh
```

Validacao esperada:

```text
OK: mysql_connect() está disponível.
```

## Estrutura

- `Dockerfile`: imagem baseada em `php:5.6-apache`
- `docker-compose.yml`: sobe o container da aplicação
- `docker-compose.offline.yml`: sobe o container sem depender de build
- `public/index.php`: página inicial
- `public/test_mysql.php`: valida a existência da função `mysql_connect()`
- `scripts/package-offline.sh`: gera o pacote offline transferível
