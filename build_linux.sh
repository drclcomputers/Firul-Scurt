#!/bin/bash
# Copyright (c) 2026 @drclcomputers. All rights reserved.
#
# This work is licensed under the terms of the MIT license.
# For a copy, see <https://opensource.org/licenses/MIT>.

# Builds the Linux version into dist/linux. Needs Swift 5.9+ (https://www.swift.org/install/linux/) and SDL2 to run:
#   Debian/Ubuntu: sudo apt install libsdl2-2.0-0     Fedora: sudo dnf install SDL2     Arch: sudo pacman -S sdl2
set -euo pipefail
cd "$(dirname "$0")"
command -v swift >/dev/null || { echo "Swift isn't installed. See https://www.swift.org/install/linux/"; exit 1; }
swift build -c release --product FirulScurt --static-swift-stdlib
mkdir -p dist/linux
cp "$(swift build -c release --product FirulScurt --static-swift-stdlib --show-bin-path)/FirulScurt" dist/linux/firul-scurt
strip dist/linux/firul-scurt 2>/dev/null || true
cp Support/linux/firul-scurt.desktop Support/linux/firul-scurt.png dist/linux/
echo "Done: $(pwd)/dist/linux/firul-scurt"
