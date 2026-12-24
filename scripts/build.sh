#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

rm -rf dist
mkdir dist
cp -R updates install.sh install-twilight.sh appimage.sh favicon.svg robots.txt _headers dist/

commit="${WORKERS_CI_COMMIT_SHA:-$(git rev-parse HEAD 2>/dev/null || echo unknown)}"
cat > dist/status.xml <<EOF
<?xml version="1.0"?>
<status state="ok" commit="${commit}" built="$(date -u +%Y-%m-%dT%H:%M:%SZ)"/>
EOF

cd dist
python3 ../scripts/write_redirects.py
