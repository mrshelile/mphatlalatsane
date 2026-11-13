#!/usr/bin/env bash
set -e
root="$(cd "$(dirname "$0")/.." && pwd)"
for dir in "$root/packages/data_layer" "$root"; do
  (cd "$dir" && flutter pub get && dart run build_runner build --delete-conflicting-outputs)
done
