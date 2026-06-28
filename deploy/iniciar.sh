#!/usr/bin/env bash
# Sobe o ambiente ABYON / ERPNext. Uso: ./iniciar.sh
set -euo pipefail
cd "$(dirname "$0")"

PROJECT="abyon"

if [ ! -f .env ]; then
  echo "==> Criando .env a partir de .env.example (ajuste as senhas depois)."
  cp .env.example .env
fi

# shellcheck disable=SC1091
set -a; . ./.env; set +a
SITE="${SITE_NAME:-abyon.localhost}"
PORT="${HTTP_PORT:-8080}"

echo "==> Baixando imagens e subindo os servicos (pode demorar na 1a vez)..."
docker compose --env-file .env -p "$PROJECT" up -d

echo "==> Aguardando a criacao do site '$SITE' (1-3 min na 1a vez)..."
# O servico create-site roda uma vez e termina; esperamos ele concluir.
for _ in $(seq 1 60); do
  if docker compose -p "$PROJECT" ps create-site --status exited >/dev/null 2>&1 \
     && docker compose -p "$PROJECT" exec -T backend test -d "sites/$SITE" 2>/dev/null; then
    break
  fi
  sleep 5
done

echo ""
echo "============================================================"
echo "  ABYON no ar!  ->  http://localhost:$PORT"
echo "  Usuario: Administrator"
echo "  Senha:   ${ADMIN_PASSWORD:-admin}"
echo "------------------------------------------------------------"
echo "  Aplique a marca ABYON com:   ./aplicar-marca-abyon.sh"
echo "============================================================"
