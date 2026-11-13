
# Run code generation (Freezed + Isar)
# for packages that require code generation.

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot

$packages = @(
    "$root\packages\data_layer",
    $root
)

foreach ($dir in $packages) {

    if (-not (Test-Path "$dir\pubspec.yaml")) {
        Write-Host "Skipping: $dir (no pubspec.yaml)" -ForegroundColor Yellow
        continue
    }

    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host "Generating code in: $dir" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan

    Push-Location $dir

    try {
        flutter pub get

        if ($LASTEXITCODE -ne 0) {
            throw "flutter pub get failed in $dir"
        }

        dart run build_runner build --delete-conflicting-outputs

        if ($LASTEXITCODE -ne 0) {
            throw "build_runner failed in $dir"
        }
    }
    finally {
        Pop-Location
    }
}

Write-Host "`nCode generation completed successfully." -ForegroundColor Green
