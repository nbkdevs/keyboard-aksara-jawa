#!/usr/bin/env bash
# Builds extension/edge, extension/firefox and release/*.zip from extension/src
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf extension/edge extension/firefox release/keyboard-aksara-jawa-*.zip
mkdir -p release
for t in edge firefox; do
  mkdir -p extension/$t
  cp -r extension/src/. extension/$t/
  cp extension/manifest.$t.json extension/$t/manifest.json
done
python3 tools/zipdir.py extension/edge release/keyboard-aksara-jawa-edge-chrome-1.0.0.zip
python3 tools/zipdir.py extension/firefox release/keyboard-aksara-jawa-firefox-1.0.0.zip
ls -l release
