# Copyright (c) 2026 @drclcomputers. All rights reserved.
#
# This work is licensed under the terms of the MIT license.
# For a copy, see <https://opensource.org/licenses/MIT>.

# Builds the Windows version into dist\windows. Needs Swift 5.9+ for Windows (https://www.swift.org/install/windows/).
# Run it from PowerShell:  powershell -ExecutionPolicy Bypass -File build_windows.ps1
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
if (-not (Get-Command swift -ErrorAction SilentlyContinue)) { throw "Swift isn't installed. See https://www.swift.org/install/windows/" }

swift build -c release --product FirulScurt
if ($LASTEXITCODE -ne 0) { throw "The build failed." }
$bin = (swift build -c release --product FirulScurt --show-bin-path | Select-Object -Last 1).Trim()
$out = "dist\windows"
New-Item -ItemType Directory -Force $out | Out-Null
Copy-Item "$bin\FirulScurt.exe" $out -Force

# The Swift runtime, so the game also runs on PCs without Swift
$core = Get-Command swiftCore.dll -ErrorAction SilentlyContinue
if ($core) { Copy-Item (Join-Path (Split-Path $core.Source) "*.dll") $out -Force }
else { Write-Warning "swiftCore.dll isn't on the PATH, so the Swift runtime wasn't copied. The game will only run where Swift is installed." }

# SDL2, from its official release page
if (-not (Test-Path "$out\SDL2.dll")) {
  $zip = Join-Path $env:TEMP "SDL2-2.30.9-win32-x64.zip"
  Invoke-WebRequest "https://github.com/libsdl-org/SDL/releases/download/release-2.30.9/SDL2-2.30.9-win32-x64.zip" -OutFile $zip
  Expand-Archive $zip -DestinationPath (Join-Path $env:TEMP "SDL2-firul") -Force
  Copy-Item (Join-Path $env:TEMP "SDL2-firul\SDL2.dll") $out -Force
}
Write-Host "Done: $PSScriptRoot\$out\FirulScurt.exe"
