#!/bin/bash
# Usage: bash scripts/fix_paths.sh <design_folder>
# If a symbol is in the design folder, remove the old folder name in front of it.
dir="${1:?Give the design folder, e.g. buffer}"

for sym in "$dir"/*.sym; do
  [ -e "$sym" ] || continue
  name=$(basename "$sym")
  sed -i "s|^C {[^}]*/$name}|C {$name}|" "$dir"/*.sch
done

echo "Symbols that still use a folder path:"
grep -H "^C {[^}]*/" "$dir"/*.sch
