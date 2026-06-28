#!/usr/bin/env bash
# Atualiza o ABYON: pega a versao mais nova do ERPNext v15 e migra o banco.
# Uso: ./atualizar.sh
# (Para atualizar o codigo do projeto, rode antes:  git pull )
set -euo pipefail
cd "$(dirname "$0")"

PROJECT="abyon"
# shellcheck disable=SC1091
[ -f .env ] && { set -a; . ./.env; set +a; }
SITE="${SITE_NAME:-abyon.localhost}"

echo "==> Baixando a versao mais nova das imagens (ERPNext v15)..."
docker compose -p "$PROJECT" pull

echo "==> Recriando os servicos com a nova versao..."
docker compose --env-file .env -p "$PROJECT" up -d

echo "==> Aguardando o backend ficar pronto..."
for _ in $(seq 1 24); do
  if docker compose -p "$PROJECT" exec -T backend test -d "sites/$SITE" 2>/dev/null; then
    break
  fi
  sleep 5
done

echo "==> Migrando o banco de dados para a nova versao..."
docker compose -p "$PROJECT" exec -T backend bench --site "$SITE" migrate

echo "==> Reaplicando a marca ABYON e limpando cache..."
docker compose -p "$PROJECT" exec -T backend bench --site "$SITE" clear-cache >/dev/null 2>&1 || true

echo ""
echo "OK! ABYON atualizado. Recarregue o navegador (Ctrl+Shift+R)."
