#!/usr/bin/env bash
set -euo pipefail

mkdir -p dist/ios
cargo build --release -p go4-architecture --target aarch64-apple-ios
cargo build --release -p go4-architecture --target aarch64-apple-ios-sim
xcodebuild -create-xcframework \
  -library target/aarch64-apple-ios/release/libgo4_architecture.a \
  -library target/aarch64-apple-ios-sim/release/libgo4_architecture.a \
  -output dist/ios/Go4Architecture.xcframework
