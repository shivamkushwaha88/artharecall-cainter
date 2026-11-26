@echo off
cd /d "%~dp0"
echo Starting ArthaRecall CA Inter May 2027 (FastAPI PWA)...
python -m uvicorn api:app --host 127.0.0.1 --port 8501
pause
