#!/usr/bin/env bash
# Follow live Drafter dev-server output written by run-3039.sh (logs/vite-3039.log).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$ROOT/logs/vite-3039.log"

if [[ ! -f "$LOG_FILE" ]]; then
  echo "Log file not found: $LOG_FILE" >&2
  echo "Start the app with ./run-3039.sh first (it creates logs/vite-3039.log)." >&2
  exit 1
fi

echo "Tailing $LOG_FILE (Ctrl+C to stop watching)" >&2
tail -f "$LOG_FILE"
