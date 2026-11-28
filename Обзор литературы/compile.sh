#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
build_dir=$(mktemp -d)
trap 'rm -rf -- "$build_dir"' EXIT

latexmk -xelatex -interaction=nonstopmode -halt-on-error -outdir="$build_dir" main.tex
cp "$build_dir/main.pdf" main.pdf
printf 'Готово: %s/main.pdf\n' "$PWD"
