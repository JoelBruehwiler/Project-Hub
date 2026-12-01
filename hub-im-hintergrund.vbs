' Projekt-Hub unsichtbar im Hintergrund (neu) starten.
' Beendet einen laufenden Hub, holt Updates und startet ihn ohne Fenster neu.
' Wird beim Anmelden automatisch ausgefuehrt (siehe Hub-Autostart-einrichten.vbs).
' Protokoll: data\hub.log
Option Explicit
Dim sh, fso, dir, wmi, p
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
sh.CurrentDirectory = dir

' laufenden Hub aus diesem Ordner beenden, damit Updates aktiv werden
Set wmi = GetObject("winmgmts:\\.\root\cimv2")
For Each p In wmi.ExecQuery("SELECT * FROM Win32_Process WHERE Name='node.exe'")
  If Not IsNull(p.CommandLine) Then
    If InStr(LCase(p.CommandLine), LCase(dir & "\server.js")) > 0 Then p.Terminate
  End If
Next
WScript.Sleep 500

If Not fso.FolderExists(dir & "\data") Then fso.CreateFolder(dir & "\data")
sh.Run "cmd /c start-hub.bat --background > data\hub.log 2>&1", 0, False
