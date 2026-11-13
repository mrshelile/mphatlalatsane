
#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

PACKAGES=(
  "$ROOT/packages/data_layer"
  "$ROOT"
)

for DIR in "${PACKAGES[@]}"; do
  if [[ ! -f "$DIR/pubspec.yaml" ]]; then
    echo "Skipping $DIR: pubspec.yaml not found"
    continue
  fi

  echo
  echo "========================================"
  echo "Generating code: $DIR"
  echo "========================================"

  (
    cd "$DIR"

    echo "Resolving dependencies..."
    flutter pub get

    echo "Running build_runner..."
    dart run build_runner build --delete-conflicting-outputs
  )

  echo "Successfully generated: $DIR"
done

echo
echo "All code generation completed successfully."
