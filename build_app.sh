#!/bin/bash
# Copyright (c) 2026 @drclcomputers. All rights reserved.
#
# This work is licensed under the terms of the MIT license.
# For a copy, see <https://opensource.org/licenses/MIT>.

# Builds "Firul Scurt.app" next to this script. Needs macOS 12+ and Xcode or the Command Line Tools.
set -euo pipefail
cd "$(dirname "$0")"
if ! xcrun --find swift >/dev/null 2>&1; then
  echo "Swift isn't installed. Run:  xcode-select --install   and then try again."; exit 1
fi
echo "Compiling (the first time takes a minute or two)..."
swift build -c release --product FirulScurt
BIN="$(swift build -c release --product FirulScurt --show-bin-path)/FirulScurt"
APP="Firul Scurt.app"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$BIN" "$APP/Contents/MacOS/FirulScurt"
cp Support/AppIcon.icns "$APP/Contents/Resources/AppIcon.icns"
cp Support/Info.plist "$APP/Contents/Info.plist"
codesign --force --sign - "$APP"
echo "Done: $(pwd)/$APP"
[ "${OPEN_APP:-1}" = "0" ] || open "$APP"
