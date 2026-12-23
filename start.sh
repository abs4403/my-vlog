#!/usr/bin/env bash
# macOS / Linux:  ./start.sh   (first run installs everything into a private environment; needs internet once)
cd "$(dirname "$0")"
if [ ! -x .venv/bin/python ]; then
  echo "Setting up VlogCraft for the first time. This takes a few minutes..."
  python3 -m venv .venv || { echo "Python 3.9+ is required (python3 -m venv failed)."; exit 1; }
  .venv/bin/python -m pip install --upgrade pip
  .venv/bin/python -m pip install -r requirements.txt || .venv/bin/python -m pip install PySide6-Essentials faster-whisper opencv-python-headless numpy Pillow imageio-ffmpeg
fi
exec .venv/bin/python run.py
