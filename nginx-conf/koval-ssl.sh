#!/bin/sh
set -eu
cd /etc/nginx/certs
name=oleksii-koval
renew() {
    if [ ! -s "$name.key" ] || ! openssl x509 -in "$name.crt" -checkend 2592000 -noout 2>/dev/null; then
        openssl req -x509 -newkey rsa:2048 -nodes -days 365 \
            -keyout "$name.key" -out "$name.crt" -subj "/CN=$name.local" \
            -addext "subjectAltName=DNS:$name.local,DNS:www.$name.local"
        if [ -s /var/run/nginx.pid ]; then nginx -s reload; fi
    fi
}
renew
(while sleep 86400; do renew; done) &
exec nginx -g 'daemon off;'
