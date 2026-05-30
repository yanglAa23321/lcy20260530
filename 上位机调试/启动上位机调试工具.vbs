Option Explicit

Dim fso, shell, scriptDir, batPath, htmlPath, cmd
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")

scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
batPath = fso.BuildPath(scriptDir, "LaunchSerialProtocolDebugger.bat")
htmlPath = fso.BuildPath(scriptDir, "DebugAssistantBrowser.html")

If Not fso.FileExists(batPath) Then
    MsgBox "Can not find launcher: " & batPath, vbCritical, "Launch Error"
    WScript.Quit 1
End If

cmd = "cmd.exe /c """ & batPath & """"
shell.Run cmd, 0, False

If fso.FileExists(htmlPath) Then
    shell.Run """" & htmlPath & """", 1, False
End If
