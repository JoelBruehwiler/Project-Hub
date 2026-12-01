@echo off
rem Projekt-Hub starten (Windows): holt zuerst Updates, dann startet der Server und oeffnet den Browser.
cd /d "%~dp0"
title Projekt-Hub
where git >nul 2>nul
if %errorlevel%==0 (
  echo Suche Updates...
  git pull --ff-only || echo Update nicht moeglich - starte mit der vorhandenen Version.
) else (
  echo Git nicht gefunden - starte ohne Update.
)
where node >nul 2>nul
if not %errorlevel%==0 (
  echo.
  echo FEHLER: Node.js ist nicht installiert. Bitte von https://nodejs.org installieren ^(LTS^) und neu starten.
  pause
  exit /b 1
)
node server.js --open
echo.
echo Der Hub wurde beendet. Falls oben ein Fehler steht, bitte an Claude schicken.
pause
