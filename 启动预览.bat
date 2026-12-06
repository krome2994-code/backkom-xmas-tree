@echo off
chcp 65001 >nul
cd /d "%~dp0"
set PORT=8000
start "" "http://localhost:%PORT%/index.html"
python -m http.server %PORT%
pause
