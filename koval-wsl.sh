#!/bin/bash
set -eu
if ! docker info >/dev/null 2>&1; then
    if [ -d /run/systemd/system ]; then
        systemctl start docker
    else
        if [ -x /usr/sbin/iptables-legacy ]; then
            update-alternatives --set iptables /usr/sbin/iptables-legacy
            update-alternatives --set ip6tables /usr/sbin/ip6tables-legacy
        fi
        nohup dockerd > /var/log/docker-koval.log 2>&1 </dev/null &
    fi
    for i in {1..45}; do
        docker info >/dev/null 2>&1 && break
        sleep 1
    done
    docker info >/dev/null
fi
grep -qw 'oleksii-koval.local' /etc/hosts || echo '127.0.0.1 oleksii-koval.local' >>/etc/hosts
