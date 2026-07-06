#!/usr/bin/env bash
set -euo pipefail

for test_file in /home/runner/work/wixir/wixir/tests/test_*.sh; do
  echo "Running ${test_file##*/}"
  bash "$test_file"
done

echo "All tests passed"
