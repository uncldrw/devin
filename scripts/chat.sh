#!/usr/bin/env bash
# Startet den Chat mit Devin. Weitere Argumente gehen an "hermes chat".
set -euo pipefail
repo="$(cd "$(dirname "$0")/.." && pwd)"
export PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"
source "$repo/scripts/ollama.sh"
ensure_ollama

# Die Persönlichkeit wird im Repo gepflegt und vor jedem Start übernommen.
home="${HERMES_HOME:-$HOME/.hermes}"
if ! cmp -s "$repo/persona/SOUL.md" "$home/SOUL.md"; then
  [ -f "$home/SOUL.md" ] && cp "$home/SOUL.md" "$home/SOUL.md.bak"
  cp "$repo/persona/SOUL.md" "$home/SOUL.md"
fi

# Vorerst nur Gedächtnis: kein Terminal, keine Dateien, kein Internet.
exec hermes chat --toolsets memory "$@"
