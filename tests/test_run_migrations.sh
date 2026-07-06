#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="/home/runner/work/wixir/wixir"
SCRIPT_PATH="$REPO_ROOT/run-migrations.sh"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
CAPTURE_FILE="$TMP_DIR/capture.txt"

cat > "$TMP_DIR/docker-compose" <<'MOCK'
#!/usr/bin/env bash
echo "$*" > "$TEST_CAPTURE_FILE"
MOCK
chmod +x "$TMP_DIR/docker-compose"

cd "$REPO_ROOT"
PATH="$TMP_DIR:$PATH" TEST_CAPTURE_FILE="$CAPTURE_FILE" bash "$SCRIPT_PATH"

actual="$(cat "$CAPTURE_FILE")"
expected="run --rm -v $(pwd)/app:/app app bash -c mix ecto.migrate"

if [[ "$actual" != "$expected" ]]; then
  echo "Expected: $expected"
  echo "Actual:   $actual"
  exit 1
fi
