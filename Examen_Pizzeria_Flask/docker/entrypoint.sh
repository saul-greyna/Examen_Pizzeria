#!/bin/sh
set -e

# Espera a que MySQL acepte conexiones antes de arrancar Flask.
if [ -n "${MYSQL_HOST:-}" ]; then
  python - "$MYSQL_HOST" "${MYSQL_PORT:-3306}" <<'PY'
import socket
import sys
import time

host, port = sys.argv[1], int(sys.argv[2])
deadline = time.time() + 90
while time.time() < deadline:
    try:
        with socket.create_connection((host, port), timeout=3):
            sys.exit(0)
    except OSError:
        time.sleep(2)
print(f"No se pudo conectar a MySQL en {host}:{port}", file=sys.stderr)
sys.exit(1)
PY
fi

exec "$@"
