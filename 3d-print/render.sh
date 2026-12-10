#!/bin/bash
cd "$(dirname "$0")"
for f in scad/*.scad; do
  b=$(basename "$f" .scad)
  case "$b" in
    B1_*|P2_*)
      openscad -o "stl/$b.stl" -D 'part="both"' "$f" > "stl/$b.log" 2>&1
      openscad -o "stl/${b}_assembled.stl" -D 'part="assembled"' "$f" >> "stl/$b.log" 2>&1 ;;
    *) openscad -o "stl/$b.stl" "$f" > "stl/$b.log" 2>&1 ;;
  esac
  echo "$b: $(grep -E 'WARNING|ERROR' stl/$b.log | head -3)"
done
