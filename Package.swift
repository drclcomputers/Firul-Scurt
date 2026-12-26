// swift-tools-version:5.9
// Copyright (c) 2026 @drclcomputers. All rights reserved.
//
// This work is licensed under the terms of the MIT license.
// For a copy, see <https://opensource.org/licenses/MIT>.

import PackageDescription

// Core is the whole game in plain Swift: rules, story, pixel renderer, sound synthesis.
// Each platform adds a thin shell called FirulScurt around it.
#if os(macOS)
let shell: [Target] = [
  .executableTarget(name: "FirulScurt", dependencies: ["Core"], path: "Sources/FirulScurt")       // SpriteKit + AVAudioEngine
]
#else
let icon = String((Context.packageDirectory + "/Support/windows/icon.res").map { $0 == "\\" ? "/" : $0 })   // the icon of the exe
let shell: [Target] = [
  .target(name: "CShell", path: "Sources/CShell", linkerSettings: [.linkedLibrary("dl", .when(platforms: [.linux]))]),
  .executableTarget(name: "FirulScurt", dependencies: ["Core", "CShell"], path: "Sources/Desktop", linkerSettings: [   // SDL2
    .unsafeFlags(["-Xlinker", "/SUBSYSTEM:WINDOWS", "-Xlinker", "/ENTRY:mainCRTStartup", "-Xlinker", icon], .when(platforms: [.windows]))
  ])
]
#endif

let package = Package(
  name: "FirulScurt",
  platforms: [.macOS(.v12)],
  targets: [
    .target(name: "Core", path: "Sources/Core", swiftSettings: [.unsafeFlags(["-O"])]),
    // Headless checks: script validation, simulated playthroughs, screenshots.
    .executableTarget(name: "Checks", dependencies: ["Core"], path: "Sources/Checks", swiftSettings: [.unsafeFlags(["-O"])]),
  ] + shell
)
