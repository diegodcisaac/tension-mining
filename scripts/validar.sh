#!/usr/bin/env bash
# Confere a estrutura das skills deste repositório.
# Uso: bash scripts/validar.sh
set -u
cd "$(dirname "$0")/.."
erros=0
falha() { echo "ERRO: $1"; erros=$((erros + 1)); }

for dir in skills/*/; do
  nome=$(basename "$dir")
  arq="${dir}SKILL.md"
  [ -f "$arq" ] || { falha "$nome: falta SKILL.md"; continue; }

  [ "$(head -1 "$arq")" = "---" ] || falha "$nome: SKILL.md não começa com cabeçalho YAML"

  nome_decl=$(awk '/^---$/{n++; next} n==1 && /^name:/{print $2; exit}' "$arq")
  [ "$nome_decl" = "$nome" ] || falha "$nome: name do cabeçalho ('$nome_decl') diferente do nome da pasta"

  desc=$(awk '/^---$/{n++; next} n==1 && /^description:/{d=1; sub(/^description: *(>-)? */,""); if(length($0)) printf "%s ", $0; next} n==1 && d && /^  /{sub(/^ +/,""); printf "%s ", $0; next} n==1 && d{exit}' "$arq")
  tam=$(printf "%s" "$desc" | wc -m | tr -d ' ')
  [ "$tam" -gt 0 ] || falha "$nome: description vazia"
  [ "$tam" -le 1024 ] || falha "$nome: description com $tam caracteres (máximo 1024)"

  grep -q "^license:" "$arq" || falha "$nome: falta license no cabeçalho"

  linhas=$(wc -l < "$arq" | tr -d ' ')
  [ "$linhas" -lt 500 ] || falha "$nome: SKILL.md com $linhas linhas (máximo 499)"

  for ref in $(grep -o '`\(references\|exemplos\)/[^`]*`' "$arq" | tr -d '`' | sort -u); do
    [ -f "${dir}${ref}" ] || falha "$nome: arquivo citado não existe: $ref"
  done

  ls "${dir}exemplos/"*.md >/dev/null 2>&1 || falha "$nome: falta exemplo de saída em exemplos/"

  echo "ok: $nome ($linhas linhas, description com $tam caracteres)"
done

# Links relativos em todos os arquivos markdown
while IFS= read -r md; do
  base=$(dirname "$md")
  for alvo in $(grep -o '](\([^)#]*\)' "$md" | sed 's/^](//' | grep -v '^http' | grep -v '^$' | sort -u); do
    [ -e "$base/$alvo" ] || falha "$md: link quebrado para $alvo"
  done
done < <(find . -name "*.md" -not -path "./.git/*" -not -path "./node_modules/*")

for f in README.md README.en.md LICENSE CREDITOS.md .claude-plugin/marketplace.json .claude-plugin/plugin.json; do
  [ -f "$f" ] || falha "falta $f"
done

for j in .claude-plugin/marketplace.json .claude-plugin/plugin.json; do
  python3 -c "import json,sys; json.load(open('$j'))" 2>/dev/null || falha "$j: JSON inválido"
done

if [ "$erros" -eq 0 ]; then
  echo "Tudo certo."
else
  echo "$erros erro(s)."
  exit 1
fi
