# Run code generation (freezed + isar) for every package that needs it.
$root = Split-Path -Parent $PSScriptRoot
foreach ($dir in @("$root\packages\data_layer", $root)) {
  Push-Location $dir
  flutter pub get
  dart run build_runner build --delete-conflicting-outputs
  Pop-Location
}
