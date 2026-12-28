#!/usr/bin/env bash
set -euo pipefail

mkdir -p dist/linux
cargo build --release -p go4-architecture --target x86_64-unknown-linux-gnu
cp target/x86_64-unknown-linux-gnu/release/libgo4_architecture.so dist/linux/

if rustup target list --installed | grep -q aarch64-unknown-linux-gnu; then
  mkdir -p dist/go4-os-arm64
  cargo build --release -p go4-architecture --target aarch64-unknown-linux-gnu
  cp target/aarch64-unknown-linux-gnu/release/libgo4_architecture.so dist/go4-os-arm64/
fi
