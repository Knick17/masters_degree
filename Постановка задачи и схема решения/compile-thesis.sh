#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
build_dir=$(mktemp -d .texbuild.XXXXXXXX)
trap 'rm -rf -- "$build_dir"' EXIT

latexmk -xelatex -interaction=nonstopmode -halt-on-error \
  -outdir="$build_dir" thesis.tex

mv -f -- "$build_dir/thesis.pdf" thesis.pdf
printf 'Готово: %s/thesis.pdf\n' "$PWD"
