' Einmal doppelklicken: Der Projekt-Hub startet ab jetzt bei jeder Anmeldung
' unsichtbar im Hintergrund und ist im Browser unter http://localhost:3000 erreichbar.
Option Explicit
Dim sh, fso, dir, lnk
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)

' Verknuepfung im Autostart-Ordner anlegen
Set lnk = sh.CreateShortcut(sh.SpecialFolders("Startup") & "\Projekt-Hub.lnk")
lnk.TargetPath = "wscript.exe"
lnk.Arguments = """" & dir & "\hub-im-hintergrund.vbs"""
lnk.WorkingDirectory = dir
lnk.Description = "Projekt-Hub im Hintergrund starten"
lnk.Save

' jetzt gleich starten und Browser oeffnen
sh.Run "wscript.exe """ & dir & "\hub-im-hintergrund.vbs""", 0, True
WScript.Sleep 4000
sh.Run "http://localhost:3000"

MsgBox "Fertig!" & vbCrLf & vbCrLf & _
  "Der Projekt-Hub laeuft jetzt im Hintergrund und startet ab sofort bei jeder Anmeldung automatisch." & vbCrLf & vbCrLf & _
  "Im Browser: http://localhost:3000  (am besten als Lesezeichen speichern)" & vbCrLf & vbCrLf & _
  "Neu starten / Updates holen: hub-im-hintergrund.vbs doppelklicken" & vbCrLf & _
  "Ausschalten: Hub-Autostart-entfernen.vbs doppelklicken", vbInformation, "Projekt-Hub"
