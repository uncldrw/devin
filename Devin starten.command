#!/bin/bash
# Im Finder doppelklicken: öffnet ein Terminalfenster und startet den Sprachchat.
cd "$(dirname "$0")" || exit 1
clear
./scripts/talk.sh || { echo; read -r -p "Devin konnte nicht starten. Zum Schließen Enter drücken. "; }
