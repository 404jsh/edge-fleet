#!/bin/sh
# Fleet xray wrapper: UUID/WSPATH hardcoded (platform env vars proved unreliable, Lixev 2026-11-26).
UUID="${UUID:-}"
WSPATH="${WSPATH:-/tk-rail}"
PORT="${PORT:-8080}"
[ -n "$UUID" ] || { echo "UUID env missing" >&2; exit 1; }
mkdir -p /etc/xray
printf '%s' '{"log":{"loglevel":"warning"},"inbounds":[{"port":8081,"listen":"127.0.0.1","protocol":"vless","settings":{"clients":[{"id":"'$UUID'"}]},"streamSettings":{"network":"ws","wsSettings":{"path":"'$WSPATH'"}}}],"outbounds":[{"protocol":"freedom"}]}' > /etc/xray/config.json
sed -i "s/__PORT__/$PORT/g" /etc/nginx/nginx.conf
/usr/local/bin/xray run -config /etc/xray/config.json &
exec nginx -g 'daemon off;'
