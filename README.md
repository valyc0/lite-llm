# litellm

Proxy LiteLLM con 3 connessioni sullo stesso alias `deepseek-v4.1-flash:free`:

- 2× TokenHarbor (`order: 1`, bilanciate tra loro)
- 1× Coarena (`order: 2`, usata quando TokenHarbor risponde 429/timeout/5xx)

Il modello lo sceglie LiteLLM tramite `general_settings.completion_model`: il client non deve mandare `model`.

## Avvio

```bash
cp .env.example .env   # se manca
# inserisci in .env: TOKENHARBOR_API_KEY_1, TOKENHARBOR_API_KEY_2, COARENA_API_KEY
./start.sh
```

## Curl di prova

```bash
curl -sS http://localhost:4000/v1/chat/completions \
  -H "Authorization: Bearer sk-litellm-local" \
  -H "Content-Type: application/json" \
  -d '{
    "messages": [{"role": "user", "content": "Why is the sky blue?"}]
  }'
```

Per vedere quale connessione ha risposto, aggiungi `-D - -o /dev/null` e cerca `x-litellm-model-id`:

```bash
curl -sS -D - -o /dev/null http://localhost:4000/v1/chat/completions \
  -H "Authorization: Bearer sk-litellm-local" \
  -H "Content-Type: application/json" \
  -d '{
    "messages": [{"role": "user", "content": "Why is the sky blue?"}]
  }' | grep -i "x-litellm-model-id"
```

Valori possibili: `tokenharbor-1`, `tokenharbor-2`, `coarena-1`.

Se in `.env` hai cambiato `LITELLM_MASTER_KEY`, usa quella nel header `Authorization`.
