#!/bin/sh
set -e
PORT=${SERVER_PORT:-${PORT:-8080}}
echo "Starting Xray on port $PORT"
if [ ! -x ./xray ]; then
  echo "Downloading Xray-core v25.10.15..."
  if command -v curl >/dev/null 2>&1; then
    curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v25.10.15/Xray-linux-64.zip
  else
    wget -O /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v25.10.15/Xray-linux-64.zip
  fi
  if command -v unzip >/dev/null 2>&1; then
    unzip -o /tmp/xray.zip -d . xray
  else
    python3 -c "import zipfile; zipfile.ZipFile('/tmp/xray.zip').extract('xray', '.')"
  fi
  chmod +x ./xray
  rm -f /tmp/xray.zip
fi
sed -i "s/\"port\": *[0-9]*/\"port\": $PORT/" config.json
exec ./xray -config config.json
