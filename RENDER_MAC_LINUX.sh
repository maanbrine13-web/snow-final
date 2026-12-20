#!/bin/bash
cd "$(dirname "$0")"
command -v node >/dev/null || { echo "Install Node.js (LTS) from https://nodejs.org first."; exit 1; }
npm ci || npm install
GL=angle CONCURRENCY=2 node ci/render.mjs || GL=swangle CONCURRENCY=2 node ci/render.mjs
echo "DONE: out/snow-falls-upward.mp4"
