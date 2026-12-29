#!/bin/sh
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d "${TMPDIR:-/tmp}/halving-lines.XXXXXXXX")
for pass in 1 2; do
    pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error \
        -output-directory="$out" halving-lines.tex
done
printf '%s\n' "$out/halving-lines.pdf"
