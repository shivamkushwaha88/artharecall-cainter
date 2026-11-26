@echo off
echo Setting up Project 88 to automatically start on Windows boot...
powershell -NoProfile -Command "$startup = [Environment]::GetFolderPath('Startup'); $wsh = New-Object -ComObject WScript.Shell; $sc = $wsh.CreateShortcut(\"$startup\Project 88 Startup.lnk\"); $sc.TargetPath = 'wscript.exe'; $sc.Arguments = '\"C:\Users\shiva\OneDrive\Documents 1\Project 88\launch_project_88.vbs\"'; $sc.WorkingDirectory = 'C:\Users\shiva\OneDrive\Documents 1\Project 88'; $sc.Save(); Write-Host 'Auto-start enabled! Project 88 will automatically boot on laptop startup.'"
pause
