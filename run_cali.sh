#!/bin/bash

# Percorso del modello
MODEL_DIR="$HOME/colibri-models/qwen3-0.6b"

# Permette l'ascolto su 0.0.0.0 senza API key
export COLI_ALLOW_INSECURE_BIND=1

# Assicura che coli sia nel PATH
export PATH="$PATH:$HOME/.local/share/colibri/terminal/app"

echo "Avvio Colibri Web UI..."
coli web \
  --model "$MODEL_DIR" \
  --host 0.0.0.0 \
  --allowed-host '*' \
  --no-browser
