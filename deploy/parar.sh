#!/usr/bin/env bash
# Para o ambiente ABYON. Uso: ./parar.sh [--apagar-tudo]
#   sem argumentos : apenas para os conteineres (dados preservados)
#   --apagar-tudo  : para E apaga os volumes (ZERA o banco de dados!)
set -euo pipefail
cd "$(dirname "$0")"

PROJECT="abyon"

if [ "${1:-}" = "--apagar-tudo" ]; then
  echo "==> ATENCAO: apagando conteineres E volumes (banco sera perdido)."
  docker compose -p "$PROJECT" down -v
else
  echo "==> Parando conteineres (dados preservados)."
  docker compose -p "$PROJECT" down
fi
