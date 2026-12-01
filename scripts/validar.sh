#!/usr/bin/env bash
# Valida o frontmatter de cada skills/*/SKILL.md
set -euo pipefail
cd "$(dirname "$0")/.."
erros=0
for f in skills/*/SKILL.md; do
  pasta=$(basename "$(dirname "$f")")
  if [ "$(head -n1 "$f")" != "---" ]; then
    echo "ERRO $f: falta frontmatter"; erros=$((erros+1)); continue
  fi
  fm=$(awk 'NR==1{next} /^---$/{exit} {print}' "$f")
  nome=$(printf '%s\n' "$fm" | sed -n 's/^name: *//p')
  desc=$(printf '%s\n' "$fm" | sed -n 's/^description: *//p')
  [ "$nome" = "$pasta" ] || { echo "ERRO $f: name '$nome' diferente da pasta '$pasta'"; erros=$((erros+1)); }
  [ -n "$desc" ] || { echo "ERRO $f: description vazia"; erros=$((erros+1)); }
  [ ${#desc} -le 1024 ] || { echo "ERRO $f: description com mais de 1024 caracteres"; erros=$((erros+1)); }
  printf '%s' "$nome" | grep -Eq '^[a-z0-9-]{1,64}$' || { echo "ERRO $f: name inválido"; erros=$((erros+1)); }
done
[ $erros -eq 0 ] && echo "OK: $(ls skills | wc -l | tr -d ' ') skills válidas" || exit 1
