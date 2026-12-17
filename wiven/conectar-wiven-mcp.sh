#!/usr/bin/env bash
# Liga o MCP da Wiven no Claude Code do seu PC. Lê o token de ~/claude-fast/.env; ele não aparece na tela.
set -euo pipefail
ENV_FILE="$HOME/claude-fast/.env"
[ -f "$ENV_FILE" ] || { echo "Falta o arquivo $ENV_FILE (use env.exemplo)"; exit 1; }
set -a; . "$ENV_FILE"; set +a
[ -n "${WIVEN_MCP_TOKEN:-}" ] && [ "$WIVEN_MCP_TOKEN" != "cole_aqui" ] || { echo "WIVEN_MCP_TOKEN vazio no .env"; exit 1; }
claude mcp remove wiven -s user >/dev/null 2>&1 || true
claude mcp add --transport http -s user wiven https://app.wiven.com.br/api/mcp \
  --header "Authorization: Bearer $WIVEN_MCP_TOKEN" >/dev/null
echo "MCP da Wiven ligado. Confira com: claude mcp list"
