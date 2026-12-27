# Wird von setup.sh und chat.sh eingebunden: startet Ollama, falls es nicht läuft.
OLLAMA_URL="http://127.0.0.1:11434"

ensure_ollama() {
  curl -sf -m 2 "$OLLAMA_URL/api/version" >/dev/null && return 0
  echo "Starte Ollama …"
  mkdir -p "$HOME/.ollama/logs"
  # Spart Arbeitsspeicher beim langen Kontext.
  OLLAMA_FLASH_ATTENTION=1 OLLAMA_KV_CACHE_TYPE=q8_0 OLLAMA_HOST=127.0.0.1:11434 OLLAMA_KEEP_ALIVE=15m \
    nohup ollama serve >"$HOME/.ollama/logs/devin-serve.log" 2>&1 &
  for _ in $(seq 1 30); do
    curl -sf -m 2 "$OLLAMA_URL/api/version" >/dev/null && return 0
    sleep 1
  done
  echo "Ollama antwortet nicht. Log: ~/.ollama/logs/devin-serve.log" >&2
  return 1
}
