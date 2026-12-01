#!/bin/bash
# Projekt-Hub starten (Mac): holt zuerst Updates, dann startet der Server und öffnet den Browser.
cd "$(dirname "$0")"
if command -v git >/dev/null; then
  echo "Suche Updates..."
  git pull --ff-only || echo "Update nicht möglich – starte mit der vorhandenen Version."
fi
if ! command -v node >/dev/null; then
  echo "FEHLER: Node.js ist nicht installiert. Bitte von https://nodejs.org installieren (LTS)."; read -r; exit 1
fi
node server.js --open
echo "Der Hub wurde beendet. Falls oben ein Fehler steht, bitte an Claude schicken."; read -r
