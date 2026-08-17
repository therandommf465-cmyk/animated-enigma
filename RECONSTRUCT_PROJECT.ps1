$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$map = @{
    "README.md" = "README.md"
    "GITHUB_ACTIONS_BUILD.md" = "GITHUB_ACTIONS_BUILD.md"
    "BUILD_FOR_WINDOWS_SIDELOADLY.md" = "BUILD_FOR_WINDOWS_SIDELOADLY.md"
    "IslandPiPPrototypeTests__IslandPiPPrototypeTests.swift" = "IslandPiPPrototypeTests/IslandPiPPrototypeTests.swift"
    "IslandPiPPrototype.xcodeproj__project.pbxproj" = "IslandPiPPrototype.xcodeproj/project.pbxproj"
    "IslandPiPPrototype.xcodeproj__xcshareddata__xcschemes__IslandPiPPrototype.xcscheme" = "IslandPiPPrototype.xcodeproj/xcshareddata/xcschemes/IslandPiPPrototype.xcscheme"
    "IslandPiPPrototype__Info.plist" = "IslandPiPPrototype/Info.plist"
    "IslandPiPPrototype__Services__DeviceDiagnostics.swift" = "IslandPiPPrototype/Services/DeviceDiagnostics.swift"
    "IslandPiPPrototype__Services__Haptics.swift" = "IslandPiPPrototype/Services/Haptics.swift"
    "IslandPiPPrototype__UI__ContentView.swift" = "IslandPiPPrototype/UI/ContentView.swift"
    "IslandPiPPrototype__PiP__PiPVideoAssetFactory.swift" = "IslandPiPPrototype/PiP/PiPVideoAssetFactory.swift"
    "IslandPiPPrototype__PiP__PiPController.swift" = "IslandPiPPrototype/PiP/PiPController.swift"
    "IslandPiPPrototype__Models__IslandModels.swift" = "IslandPiPPrototype/Models/IslandModels.swift"
    "IslandPiPPrototype__App__IslandPiPPrototypeApp.swift" = "IslandPiPPrototype/App/IslandPiPPrototypeApp.swift"
    "IslandPiPPrototype__Demo__DemoController.swift" = "IslandPiPPrototype/Demo/DemoController.swift"
    "IslandPiPPrototype__Island__IslandView.swift" = "IslandPiPPrototype/Island/IslandView.swift"
    "IslandPiPPrototype__Island__IslandController.swift" = "IslandPiPPrototype/Island/IslandController.swift"
    ".github__workflows__build-ios.yml" = ".github/workflows/build-ios.yml"
}

foreach ($file in $map.Keys) {
    $relative = $map[$file]
    $target = Join-Path $root $relative
    $dir = Split-Path -Parent $target
    if ($dir) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    Copy-Item -Force (Join-Path $root $file) $target
}
Write-Host "Project reconstructed successfully."
Write-Host "Open: $root\IslandPiPPrototype.xcodeproj"
