#!/usr/bin/env bash
# Monta o guia em HTML (A4) a partir dos .md. Depois: Chrome/Edge imprime em PDF.
# Uso: bash montar-html.sh   -> gera ../saida/metodo-sono-tranquilo.html
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p saida
CAPS=( "01-capa.png|Método Sono Tranquilo|"
       "02-comece-aqui.png|Comece aqui|guia/00-comece-aqui.md"
       "03-noites.png|Módulo 1: Noites|guia/01-modulo-noites.md"
       "04-sonecas.png|Módulo 2: Sonecas|guia/02-modulo-sonecas.md"
       "05-regressoes.png|Módulo 3: Regressões|guia/03-modulo-regressoes.md"
       "06-caderno.png|Caderno de exercícios|guia/04-caderno-de-exercicios.md"
       "07-bonus-2-a-4-anos.png|Bônus: Sono de 2 a 4 anos|bonus/05-bonus-2-a-4-anos.md" )
TMP=$(mktemp)
for c in "${CAPS[@]}"; do
  IFS='|' read -r img tit md <<< "$c"
  printf '\n<div class="abertura"><img src="../imagens/%s" alt=""><div class="t">%s</div></div>\n\n' "$img" "$tit" >> "$TMP"
  [ -n "$md" ] && { printf '<div class="capitulo">\n\n' >> "$TMP"; cat "$md" >> "$TMP"; printf '\n\n</div>\n' >> "$TMP"; }
done
pandoc "$TMP" -f markdown -t html5 -s --wrap=none --metadata pagetitle="Método Sono Tranquilo" \
  -H <(printf "<style>\n"; cat _gerador/estilo.css; printf "</style>\n") -o saida/metodo-sono-tranquilo.html
rm -f "$TMP"
echo "OK: saida/metodo-sono-tranquilo.html"
# PDF (no PC, com Chrome instalado):
# chrome --headless --disable-gpu --no-pdf-header-footer --print-to-pdf="saida/metodo-sono-tranquilo.pdf" "saida/metodo-sono-tranquilo.html"
