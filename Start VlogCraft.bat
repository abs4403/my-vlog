@echo off
REM Windows: double-click. First run creates a private Python environment and installs everything (needs internet once).
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe (
  echo Setting up VlogCraft for the first time. This takes a few minutes...
  python -m venv .venv || (echo Python 3.9+ is required. Install it from python.org and tick "Add Python to PATH". & pause & exit /b 1)
  .venv\Scripts\python -m pip install --upgrade pip
  .venv\Scripts\python -m pip install -r requirements.txt || (echo Some optional packages failed - trying core packages only... & .venv\Scripts\python -m pip install PySide6-Essentials faster-whisper opencv-python-headless numpy Pillow imageio-ffmpeg)
)
.venv\Scripts\python run.py
if errorlevel 1 pause
