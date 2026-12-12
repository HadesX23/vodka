#!/usr/bin/env bash
# Launch GTA VI through the VODKA Linux/Proton layer (Series S preset).
set -euo pipefail
cd "$(dirname "$0")"

exec mangohud ./linux/run.sh "$@" -- --console series-s
