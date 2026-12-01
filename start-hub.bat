@echo off
rem Projekt-Hub starten (Windows): holt zuerst Updates, dann startet der Server und oeffnet den Browser.
rem Mit --background (von hub-im-hintergrund.vbs) laeuft er ohne Fenster und ohne Rueckfragen.
cd /d "%~dp0"
title Projekt-Hub
set "BG="
if /i "%~1"=="--background" set "BG=1"

rem Git suchen: installiertes Git oder das Git, das GitHub Desktop mitbringt
set "GIT="
where git >nul 2>nul && set "GIT=git"
if not defined GIT (
  for /d %%D in ("%LOCALAPPDATA%\GitHubDesktop\app-*") do (
    if exist "%%D\resources\app\git\cmd\git.exe" set "GIT=%%D\resources\app\git\cmd\git.exe"
  )
)
if defined GIT (
  echo Suche Updates...
  "%GIT%" pull --ff-only || echo Update nicht moeglich - starte mit der vorhandenen Version.
) else (
  echo Git nicht gefunden - starte ohne Update. Tipp: in GitHub Desktop auf "Pull origin" klicken.
)

where node >nul 2>nul
if not %errorlevel%==0 (
  echo.
  echo FEHLER: Node.js ist nicht installiert. Bitte von https://nodejs.org installieren ^(LTS^) und neu starten.
  if not defined BG pause
  exit /b 1
)
if defined BG (
  node "%~dp0server.js"
  exit /b
)
node "%~dp0server.js" --open
echo.
echo Der Hub wurde beendet. Falls oben ein Fehler steht, bitte an Claude schicken.
pause
