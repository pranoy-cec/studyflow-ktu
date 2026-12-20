#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if ! command -v node >/dev/null 2>&1; then
  echo "[StudyFlow OS] Node.js was not found on PATH."
  echo "Install Node.js 20 LTS or newer from https://nodejs.org/ and run this script again."
  exit 1
fi

if [ ! -d "node_modules" ]; then
  echo "[StudyFlow OS] Installing dependencies..."
  npm install
fi

echo "[StudyFlow OS] Starting local dev server on http://localhost:5173 ..."
npm run dev
