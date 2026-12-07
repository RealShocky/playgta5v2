@echo off
rem GTA mirror server: starts serve_local.py on port 8100 in a console window.
rem Double-click to start; the relay stays up until the window is closed.
cd /d "P:\GTA\repo"
title GTA mirror server (port 8100)
py serve_local.py --port 8100 --host 0.0.0.0 --root "P:\GTA\repo\GrandV-assets\mirror\playgta5.com"
if errorlevel 1 pause