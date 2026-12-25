#!/bin/bash
# Usage: bash scripts/get_symbols.sh <design_folder>
dir="${1:?Give the design folder, e.g. opamp}"

copied=1
while [ $copied = 1 ]; do      # repeat to catch symbols inside symbols
  copied=0
  for ref in $(grep -ho '^C {[^}]*\.sym}' "$dir"/*.sch | sed 's/^C {//; s/}$//' | sort -u); do
    case $ref in sky130_fd_pr/*) continue;; esac
    name=$(basename "$ref")
    [ -e "$dir/$name" ] && continue
    mapfile -t found < <(find "$HOME/projects" -path "*/VLSI-projects" -prune -o -type f -name "$name" -print)
    if [ ${#found[@]} -eq 1 ]; then
      cp "${found[0]}" "$dir/"
      sch="${found[0]%.sym}.sch"
      [ -f "$sch" ] && [ ! -e "$dir/$(basename "$sch")" ] && cp "$sch" "$dir/"
      echo "Copied ${found[0]}"
      copied=1
    elif [ ${#found[@]} -gt 1 ]; then
      echo "Several copies of $name. Copy the right one yourself:"
      printf '  %s\n' "${found[@]}"
    fi
  done
done
