#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
chrome_bin="${CHROME_BIN:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"

if [[ ! -x "$chrome_bin" ]]; then
  if command -v google-chrome >/dev/null 2>&1; then
    chrome_bin="$(command -v google-chrome)"
  else
    echo "Chrome was not found. Set CHROME_BIN to your Chrome executable." >&2
    exit 1
  fi
fi

profile_dir="$(mktemp -d)"
trap 'rm -rf "$profile_dir"' EXIT

"$chrome_bin" \
  --headless \
  --disable-gpu \
  --no-pdf-header-footer \
  --user-data-dir="$profile_dir" \
  --print-to-pdf="$repo_dir/Eaindra-Naing-Flutter-Developer-Resume-2027.pdf" \
  "file://$repo_dir/eain-2027-flutter.html"

echo "Updated $repo_dir/Eaindra-Naing-Flutter-Developer-Resume-2027.pdf"
