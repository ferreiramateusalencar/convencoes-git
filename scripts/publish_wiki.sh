#!/usr/bin/env bash
#!/usr/bin/env bash
set -euo pipefail

# publish_wiki.sh
# Script para publicar o conteúdo da pasta `wiki/` na Wiki do GitHub.
# Uso: export GITHUB_TOKEN, GITHUB_OWNER, GITHUB_REPO && ./scripts/publish_wiki.sh

# Verifica variáveis de ambiente necessárias
if [ -z "${GITHUB_TOKEN:-}" ] || [ -z "${GITHUB_OWNER:-}" ] || [ -z "${GITHUB_REPO:-}" ]; then
  echo "ERRO: defina as variáveis de ambiente GITHUB_TOKEN, GITHUB_OWNER e GITHUB_REPO" >&2
  exit 1
fi

WIKI_SRC="wiki"
# Verifica existência da pasta de origem
if [ ! -d "$WIKI_SRC" ]; then
  echo "ERRO: pasta '$WIKI_SRC' não encontrada. Crie suas páginas em '$WIKI_SRC/'" >&2
  exit 1
fi

# Cria diretório temporário e URL remoto usando token
TMP_DIR=$(mktemp -d)
REMOTE_URL="https://${GITHUB_TOKEN}@github.com/${GITHUB_OWNER}/${GITHUB_REPO}.wiki.git"

echo "Clonando wiki remota..."
git clone "$REMOTE_URL" "$TMP_DIR"

echo "Sincronizando páginas da wiki..."
# Copia todo o conteúdo da pasta wiki/ para o repo da wiki (remove itens ausentes)
rsync -av --delete --exclude='.git' "$WIKI_SRC/" "$TMP_DIR/"

cd "$TMP_DIR"

# Configurar autor do commit (opcional)
git config user.name "${GIT_AUTHOR_NAME:-convencoes-git-bot}"
git config user.email "${GIT_AUTHOR_EMAIL:-noreply@github.com}"

# Se houver alterações, commita e envia para a wiki remota
if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -m "docs(wiki): atualiza páginas da Wiki"
  echo "Enviando alterações para a Wiki remota..."
  git push origin HEAD
  echo "Wiki publicada com sucesso."
else
  echo "Sem alterações para publicar."
fi

# Limpeza
rm -rf "$TMP_DIR"
