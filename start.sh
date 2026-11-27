#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if [ ! -f .env ]; then
  echo "Manca .env. Crealo e inserisci le chiavi:"
  echo "  cp .env.example .env"
  echo "  nano .env    # TOKENHARBOR_API_KEY_1, TOKENHARBOR_API_KEY_2, COARENA_API_KEY"
  exit 1
fi

set -a
# shellcheck disable=SC1091
source .env
set +a

for var in TOKENHARBOR_API_KEY_1 TOKENHARBOR_API_KEY_2 COARENA_API_KEY; do
  if [ -z "${!var:-}" ] || [[ "${!var}" == *"inserisci-qui"* ]]; then
    echo "$var non impostata in .env"
    exit 1
  fi
done

echo "==> Avvio litellm con docker compose..."
docker compose up -d

echo "==> Attendo litellm su http://localhost:4000 ..."
for _ in $(seq 1 60); do
  if curl -sf http://localhost:4000/health/liveliness >/dev/null 2>&1; then
    echo "    litellm pronto."
    break
  fi
  sleep 1
done

echo "==> litellm attivo su http://localhost:4000"
echo "    Prova con il curl di esempio in README.md"
