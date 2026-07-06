#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="/home/runner/work/wixir/wixir"
SCRIPT_PATH="$REPO_ROOT/create-new-schema.sh"

assert_contains() {
  local output="$1"
  local expected="$2"
  if [[ "$output" != *"$expected"* ]]; then
    echo "Expected output to contain: $expected"
    echo "Actual output: $output"
    exit 1
  fi
}

output="$(bash "$SCRIPT_PATH")"
assert_contains "$output" "Usage: ./create-new-schema <schema> <tablename> '<fields>'"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
CAPTURE_FILE="$TMP_DIR/capture.txt"

cat > "$TMP_DIR/docker-compose" <<'MOCK'
#!/usr/bin/env bash
echo "$*" > "$TEST_CAPTURE_FILE"
MOCK
chmod +x "$TMP_DIR/docker-compose"

cd "$REPO_ROOT"
PATH="$TMP_DIR:$PATH" TEST_CAPTURE_FILE="$CAPTURE_FILE" bash "$SCRIPT_PATH" Cat cats 'name:string age:integer'

actual="$(cat "$CAPTURE_FILE")"
expected="run --rm -v $(pwd)/app:/app app bash -c mix phx.gen.schema Cat cats name:string age:integer"

if [[ "$actual" != "$expected" ]]; then
  echo "Expected: $expected"
  echo "Actual:   $actual"
  exit 1
fi
