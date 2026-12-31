#!/bin/zsh
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
# Version comparison and release parsing with a simulated HTTP response: no network is touched.
xcrun swiftc -module-cache-path build/ModuleCache \
    Sources/UpdateCheck.swift Sources/UpdateRules.swift Sources/AppInfo.swift Sources/Core.swift Tests/UpdateTests.swift \
    -o build/update-tests
build/update-tests
