#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
build_dir=$(mktemp -d)
trap 'rm -rf -- "$build_dir"' EXIT

# У слайда общая преамбула с обзором литературы.
{
  sed -n '/^\\begin{document}/q;p' '../Обзор литературы/main.tex'
  printf '%s\n' '\begin{document}' '\input{main.tex}' '\end{document}'
} > "$build_dir/slide.tex"

latexmk -xelatex -interaction=nonstopmode -halt-on-error -jobname=main \
  -outdir="$build_dir" "$build_dir/slide.tex"
cp "$build_dir/main.pdf" main.pdf
printf 'Готово: %s/main.pdf\n' "$PWD"
