#!/usr/bin/env bash
# Richtet Devin auf diesem Mac ein. Kann gefahrlos mehrfach laufen.
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="$HOME/.local/bin:$PATH"
source scripts/ollama.sh

command -v ollama >/dev/null || { echo "Ollama fehlt: brew install ollama" >&2; exit 1; }
command -v hermes >/dev/null || { echo "Hermes fehlt, siehe README.md" >&2; exit 1; }

ensure_ollama
ollama create devin -f models/Modelfile   # lädt beim ersten Mal ca. 6,6 GB

hermes config set model.provider custom
hermes config set model.base_url "$OLLAMA_URL/v1"
hermes config set model.default devin
hermes config set model.context_length 64000
hermes config set approvals.mode manual

echo "Fertig. Chat starten mit: ./scripts/chat.sh"
