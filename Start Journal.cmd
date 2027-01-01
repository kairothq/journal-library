@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
 python -m venv .venv || exit /b 1
 .venv\Scripts\python.exe -m pip install -r requirements.txt || exit /b 1
)
start "" http://localhost:8765/add
.venv\Scripts\python.exe -X utf8 scripts\server.py
if errorlevel 1 pause
