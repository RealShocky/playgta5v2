@echo off
rem GTA mirror server wrapper: waits for the P: drive, then starts serve_local.py.
rem Logs to gta_server.log so boot-time failures are diagnosable.
setlocal
set LOG=P:\GTA\repo\gta_server.log
:waitdrive
if exist "P:\GTA\repo\serve_local.py" goto run
timeout /t 5 /nobreak >nul
goto waitdrive
:run
echo [%DATE% %TIME%] starting server >> "%LOG%"
"C:\Python313\python.exe" "P:\GTA\repo\serve_local.py" --port 8100 --host 0.0.0.0 --root "P:\GTA\repo\GrandV-assets\mirror\playgta5.com" >> "%LOG%" 2>&1
echo [%DATE% %TIME%] server exited (%ERRORLEVEL%) >> "%LOG%"