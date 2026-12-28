#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p .build material_compilado/presentaciones
while IFS= read -r src; do
  n=$(basename "$(dirname "$src")")
  out=".build/$n"
  mkdir -p "$out"
  for pass in 1 2; do
    if ! xelatex -halt-on-error -file-line-error -interaction=nonstopmode -output-directory="$out" -jobname="$n" "$src" >"$out/pass-$pass.txt"; then
      tail -n 60 "$out/pass-$pass.txt"
      exit 1
    fi
  done
  if grep -E 'Overfull|Missing character' "$out/$n.log"; then
    echo "Revisar advertencias en $src" >&2
    exit 1
  fi
  cp "$out/$n.pdf" "material_compilado/presentaciones/$n.pdf"
  echo "Compilado: $n"
done < <(find clases -name presentacion.tex | sort)
