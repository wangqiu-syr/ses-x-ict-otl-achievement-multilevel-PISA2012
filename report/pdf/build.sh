#!/usr/bin/env bash
# Build report/report.pdf from report/report.md: pandoc writes a standalone HTML page
# (figures embedded, MathML), and Chromium (Playwright) prints it (US Letter).
# Needs pandoc >= 3 and Node with Playwright. Run from anywhere: bash report/pdf/build.sh
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
cd "$root/report"
pandoc report.md -s --mathml --css report.css --embed-resources -o "$tmp/report.html"
node "$here/print.js" "$tmp/report.html" "$root/report/report.pdf"
echo "Wrote report/report.pdf"
