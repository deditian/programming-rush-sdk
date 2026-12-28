$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "dist/windows" | Out-Null
cargo build --release -p go4-architecture --target x86_64-pc-windows-msvc
Copy-Item "target/x86_64-pc-windows-msvc/release/go4_architecture.dll" "dist/windows/" -Force
Copy-Item "target/x86_64-pc-windows-msvc/release/go4_architecture.dll.lib" "dist/windows/" -Force -ErrorAction SilentlyContinue
