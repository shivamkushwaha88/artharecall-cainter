Set WshShell = CreateObject("WScript.Shell")
projectDir = "C:\Users\shiva\OneDrive\Documents 1\Project 88"

' Check if Streamlit is already listening on port 8501 completely silently (0 = hide window, wait for exit code)
checkCmd = "cmd /c ""netstat -ano | findstr :8501 | findstr LISTENING >nul"""
exitCode = WshShell.Run(checkCmd, 0, True)

If exitCode <> 0 Then
    ' Start Streamlit completely hidden in background (0 = hide window, false = don't wait)
    WshShell.CurrentDirectory = projectDir
    WshShell.Run "cmd /c python -m streamlit run app.py --server.port 8501 --server.headless true", 0, False
    WScript.Sleep 2500
End If

' Open directly in default web browser
WshShell.Run "http://localhost:8501"
