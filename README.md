# Devin

Persönliche KI auf Basis von [Hermes Agent](https://hermes-agent.nousresearch.com),
mit einem lokalen Modell über [Ollama](https://ollama.com). Alles läuft auf dem MacBook.

## Einrichten

```bash
brew install ollama
curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash -s -- --non-interactive --skip-browser --skip-computer-use --no-gateway-service
./scripts/setup.sh
```

## Chatten

```bash
./scripts/chat.sh
```

## Persönlichkeit ändern

`persona/SOUL.md` bearbeiten und den Chat neu starten.

## Aufbau

| Pfad | Inhalt |
|---|---|
| `persona/SOUL.md` | Persönlichkeit |
| `models/Modelfile` | Lokales Modell und Kontextgröße |
| `scripts/` | Einrichten und Chat starten |
| `docs/` | Entwurf und Entscheidungen |

Schlüssel, Gespräche und Erinnerungen liegen in `~/.hermes` und gehören nicht in
dieses öffentliche Repo.
