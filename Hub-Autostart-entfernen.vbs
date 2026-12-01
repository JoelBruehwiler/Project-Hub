' Beendet den Projekt-Hub im Hintergrund und entfernt den Autostart.
' Die Daten im Ordner data bleiben erhalten.
Option Explicit
Dim sh, fso, dir, lnkPath, wmi, p, n
Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)

lnkPath = sh.SpecialFolders("Startup") & "\Projekt-Hub.lnk"
If fso.FileExists(lnkPath) Then fso.DeleteFile lnkPath

n = 0
Set wmi = GetObject("winmgmts:\\.\root\cimv2")
For Each p In wmi.ExecQuery("SELECT * FROM Win32_Process WHERE Name='node.exe'")
  If Not IsNull(p.CommandLine) Then
    If InStr(LCase(p.CommandLine), LCase(dir & "\server.js")) > 0 Then p.Terminate: n = n + 1
  End If
Next

MsgBox "Autostart entfernt und Hub beendet." & vbCrLf & "Deine Daten bleiben erhalten." & vbCrLf & vbCrLf & _
  "Wieder einschalten: Hub-Autostart-einrichten.vbs doppelklicken", vbInformation, "Projekt-Hub"
