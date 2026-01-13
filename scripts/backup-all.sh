#!/bin/bash
set -euo pipefail

PG_CONTAINER="posgres"   # đúng tên container
DB="mattermost"
DB_USER="mmuser"
OUT_DIR="/tmp"

mkdir -p "$OUT_DIR"

echo "[1/3] Dump FULL (schema+data) custom format..."
# KHÔNG dùng -t với -Fc
docker exec "$PG_CONTAINER" pg_dump -U "$DB_USER" -Fc -d "$DB" > "$OUT_DIR/mattermost_full.dump"

echo "[2/3] Dump globals (roles/privileges)..."
# nên dùng superuser thật sự (thường là postgres)
docker exec "$PG_CONTAINER" pg_dumpall -U chillax --globals-only > "$OUT_DIR/globals.sql"

echo "[3/3] Verify dump has schema objects..."
# list archive items; nếu có TABLE/INDEX/CONSTRAINT... là OK
docker cp /tmp/mattermost_full.dump posgres:/tmp/mattermost_full.dump
docker exec -it posgres pg_restore -l /tmp/mattermost_full.dump | head -n 30


echo "Done:"
ls -lh "$OUT_DIR/mattermost_full.dump" "$OUT_DIR/globals.sql"
