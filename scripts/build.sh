#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

rm -rf dist
mkdir dist
cp -R updates install.sh install-twilight.sh appimage.sh favicon.svg robots.txt _headers dist/

cd dist
python3 ../scripts/write_redirects.py
