#!/usr/bin/env bash
# Richtet Devin auf diesem Mac ein. Kann gefahrlos mehrfach laufen.
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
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
# Nebenaufgaben würden den Zwischenspeicher des Modells leeren (12 s statt 1 s pro Antwort).
hermes config set auxiliary.title_generation.enabled false
hermes config set auxiliary.background_review.enabled false

# Sprache, komplett lokal: Whisper hört zu, Piper spricht.
hermes pm install --extra voice --extra piper
hermes config set stt.provider local
hermes config set stt.language de
hermes config set stt.local.model small
hermes config set tts.provider piper
hermes config set tts.piper.voice de_DE-thorsten-medium
hermes config set voice.voice_chat_mode chained   # nie eine Cloud-Sprachverbindung
hermes config set voice.auto_tts true
hermes config set voice.silence_duration 1.5
hermes config set voice.thinking_sound false

echo "Fertig. Tippen: ./scripts/chat.sh  Sprechen: ./scripts/talk.sh"
