#!/bin/bash
set -eu
cd "$(dirname "$0")"
if ! docker compose version >/dev/null 2>&1; then
    sudo apt-get update
    sudo apt-get install -y docker.io docker-compose-v2
fi
if [ -d /run/systemd/system ]; then
    sudo systemctl start docker
else
    sudo bash koval-wsl.sh
fi
if ! grep -qw 'oleksii-koval.local' /etc/hosts; then
    echo '127.0.0.1 oleksii-koval.local www.oleksii-koval.local' | sudo tee -a /etc/hosts
fi
if [ ! -f .env ]; then
    umask 077
    printf 'MYSQL_DATABASE=wordpress_koval\nMYSQL_USER=oleksii_koval\nMYSQL_PASSWORD=%s\nMYSQL_ROOT_PASSWORD=%s\n' "$(openssl rand -hex 20)" "$(openssl rand -hex 24)" > .env
fi
mkdir -p nginx-conf/certs
if docker info >/dev/null 2>&1; then dc=(docker compose); else dc=(sudo docker compose); fi
"${dc[@]}" up -d --build
"${dc[@]}" ps
