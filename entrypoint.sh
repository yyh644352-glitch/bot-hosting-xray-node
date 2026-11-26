#!/bin/sh
set -e
PORT=${PORT:-8080}
echo "Starting Xray on port $PORT"
sed -i "s/\"port\": *[0-9]*/\"port\": $PORT/" config.json
exec /usr/local/bin/xray -config config.json
