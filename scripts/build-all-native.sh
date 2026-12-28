#!/usr/bin/env bash
set -euo pipefail

if ! command -v cargo >/dev/null 2>&1; then
  echo "ERROR: Rust/cargo not installed in this environment." >&2
  exit 1
fi

HOST_OS="$(uname -s)"
if [[ "$HOST_OS" == "Linux" ]]; then
  bash scripts/build-go4-os-linux.sh
elif [[ "$HOST_OS" == "Darwin" ]]; then
  bash scripts/build-ios.sh
fi
