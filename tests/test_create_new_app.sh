#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="/home/runner/work/wixir/wixir"
SCRIPT_PATH="$REPO_ROOT/create-new-app.sh"

assert_contains() {
  local output="$1"
  local expected="$2"
  if [[ "$output" != *"$expected"* ]]; then
    echo "Expected output to contain: $expected"
    echo "Actual output: $output"
    exit 1
  fi
}

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

cat > "$TMP_DIR/docker" <<'MOCK'
#!/usr/bin/env bash
echo "$*" > "$TEST_CAPTURE_FILE"
MOCK
chmod +x "$TMP_DIR/docker"

run_case() {
  local tag_arg="$1"
  local expected_image="$2"
  local capture_file="$TMP_DIR/capture.txt"
  : > "$capture_file"

  local output
  output="$(cd "$REPO_ROOT" && PATH="$TMP_DIR:$PATH" TEST_CAPTURE_FILE="$capture_file" bash "$SCRIPT_PATH" $tag_arg)"

  assert_contains "$output" "You will be prompted to overwrite /app"
  assert_contains "$(cat "$capture_file")" "run -it --rm -v $(pwd)/app:/app ${expected_image} bash -c mix phx.new /app --no-ecto && mix deps.get && cd assets && npm install"
}

run_case "" "wsams/wixir:latest"
run_case "nightly" "wsams/wixir:nightly"
