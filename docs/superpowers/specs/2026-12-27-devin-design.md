# Devin: Entwurf

## Ziel
Eine persönliche KI läuft lokal auf dem MacBook, man kann mit ihr chatten, und
sie hat eine erste Persönlichkeit.

## Nicht in diesem Schritt
App-Integrationen, Messenger, Dauerbetrieb auf einem Server.

## Geprüfte Wege
- **Hermes Agent (gewählt):** kompaktes Gedächtnis, lokale Modelle, Plugins und MCP.
- **OpenClaw:** mehr Chat-Kanäle, Plugins in TypeScript, Schnittstellen aber experimentell.

## Entscheidungen
- Modell: `qwen3.5:9b` mit 64.000 Token Kontext. Das ist das Minimum für Hermes
  und passt in 18 GB Arbeitsspeicher.
- Werkzeuge: zum Start nur Gedächtnis. Terminal, Dateien und Internet bleiben aus,
  bis geklärt ist, worauf die KI zugreifen darf.
- Die Persönlichkeit wird im Repo gepflegt, private Daten bleiben in `~/.hermes`.

## Später
Jede App bekommt einen eigenen MCP-Server unter `integrations/`. So bleiben die
Integrationen vom Agenten unabhängig und haben getrennte Rechte.

## Gemessen am 27.12.2026
MacBook Pro M3 Pro, 18 GB: rund 22 Token pro Sekunde, 7,8 GB Modellspeicher,
etwa 15 Sekunden für einen Aufruf mit geladenem Modell.
