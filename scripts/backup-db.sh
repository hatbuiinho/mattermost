#!/bin/bash
set -euo pipefail

PG_CONTAINER="posgres"   # đổi đúng tên container của bạn
DB="mattermost"
DB_USER="mmuser"
OUT_DIR="/tmp"

# 1) Backup DB (custom format)
docker exec -t "$PG_CONTAINER" pg_dump -U "$DB_USER" -Fc -d "$DB" > "$OUT_DIR/mattermost.dump" &
PID_DUMP=$!

# 2) Backup globals (roles/users/privileges) - thường cần superuser postgres
docker exec -t "$PG_CONTAINER" pg_dumpall -U chillax --globals-only > "$OUT_DIR/globals.sql" &
PID_GLOBALS=$!

# Đợi cả 2 job
wait $PID_DUMP
wait $PID_GLOBALS

echo "Done:"
ls -lh "$OUT_DIR/mattermost.dump" "$OUT_DIR/globals.sql"
# scp -P 53522 /tmp/mattermost.dump /tmp/globals.sql hatbuinho@115.75.16.166:/tmp/
# scp chillax@217.15.161.222:/tmp/mattermost.dump chillax@217.15.161.222:/tmp/globals.sql ~/Downloads/
# scp ~/Downloads/mattermost_full.dump ~/Downloads/globals.sql hatbuinho@115.75.16.166:~/backup
