#!/usr/bin/env bash
set -euo pipefail

cargo ndk -t arm64-v8a -t armeabi-v7a -t x86_64 -o dist/android/jniLibs build --release -p go4-architecture
