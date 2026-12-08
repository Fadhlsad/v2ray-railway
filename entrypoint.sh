#!/bin/sh
set -e
PORT_TO_USE=${PORT:-10000}
sed -i "s/\"port\": 10000/\"port\": $PORT_TO_USE/" /app/config.json
echo "Starting Xray on port $PORT_TO_USE, path /vless"
exec /usr/local/bin/xray run -c /app/config.json
