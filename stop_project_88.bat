@echo off
echo Stopping Project 88 Streamlit server...
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8501 ^| findstr LISTENING') do (
    taskkill /F /PID %%a >nul 2>&1
    echo Process %%a terminated.
)
echo Project 88 stopped.
pause
