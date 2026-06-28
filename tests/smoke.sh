#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PATH="$ROOT_DIR/bin:$PATH"

printf 'ts-os-info\n'
ts-os-info --format json >/dev/null

printf 'ts-logparse\n'
ts-logparse --file "$ROOT_DIR/tests/fixtures/sample-java.log" --top 1 >/dev/null

printf 'ts-backup-verify\n'
tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT
printf 'backup\n' > "$tmp_dir/backup.tar"
(cd "$tmp_dir" && sha256sum backup.tar > SHA256SUMS)
ts-backup-verify \
    --path "$tmp_dir/backup.tar" \
    --checksum-file "$tmp_dir/SHA256SUMS" \
    --test-restore-command 'test -s "$BACKUP_FILE"' >/dev/null

printf 'ts-disk-alert\n'
ts-disk-alert --path / --threshold 101 --predict 1 >/dev/null

printf 'ts-healthcheck\n'
python3 -m http.server 18080 --bind 127.0.0.1 >/dev/null 2>&1 &
server_pid=$!
trap 'kill "$server_pid" >/dev/null 2>&1 || true; rm -rf "$tmp_dir"' EXIT
sleep 1
ts-healthcheck --host 127.0.0.1 --port 18080 --endpoint / >/dev/null
kill "$server_pid" >/dev/null 2>&1 || true
wait "$server_pid" 2>/dev/null || true

printf 'ts-container-audit\n'
if command -v docker >/dev/null 2>&1 || command -v podman >/dev/null 2>&1; then
    ts-container-audit --help >/dev/null
fi

printf 'ts-ssl-check\n'
ts-ssl-check --domain example.com >/dev/null

printf 'smoke checks passed\n'
