#!/usr/bin/env bash
set -euo pipefail
exec npm install --prefix "$(cd "$(dirname "$0")" && pwd)/drafter-2026"
