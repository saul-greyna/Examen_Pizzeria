#!/bin/sh
set -e

cd /app

# El volumen de node_modules puede llegar vacío en la primera ejecución.
if [ ! -d node_modules ] || [ -z "$(ls -A node_modules 2>/dev/null)" ]; then
  if [ -f package-lock.json ]; then
    npm ci
  else
    npm install
  fi
fi

exec "$@"
