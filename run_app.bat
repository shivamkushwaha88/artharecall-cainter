@echo off
title ArthaRecall - CA Inter Section Vault
cd /d "%~dp0"
echo Starting ArthaRecall Local Server...
python -m streamlit run app.py
pause
