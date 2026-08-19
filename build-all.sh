#!/usr/bin/env bash
set -euo pipefail

public_root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
build_root="$public_root/.build"

if ! command -v latexmk >/dev/null 2>&1; then
  echo "latexmk is required but was not found." >&2
  exit 1
fi

mkdir -p "$build_root"

compiled=0
while IFS= read -r -d '' tex_file; do
  relative_path=${tex_file#"$public_root/"}
  relative_dir=$(dirname "$relative_path")
  filename=$(basename "$tex_file")
  basename=${filename%.tex}
  output_dir="$build_root/$relative_dir"

  mkdir -p "$output_dir"
  printf 'Compiling %s\n' "$relative_path"
  latexmk \
    -silent \
    -cd \
    -pdf \
    -interaction=nonstopmode \
    -halt-on-error \
    -outdir="$output_dir" \
    "$tex_file"

  if [[ ! -s "$output_dir/$basename.pdf" ]]; then
    echo "Expected PDF was not created for $relative_path" >&2
    exit 1
  fi
  compiled=$((compiled + 1))
done < <(find "$public_root" -path "$build_root" -prune -o -type f -name '*.tex' -print0 | sort -z)

printf 'Successfully compiled %d documents into %s\n' "$compiled" "$build_root"
