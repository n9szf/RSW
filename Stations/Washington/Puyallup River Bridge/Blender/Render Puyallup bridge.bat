@echo off
rem Review renders of the Milwaukee Road Puyallup River bridge FF-276, Tacoma (9 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Puyallup bridge.txt"
"%BL%" -b -P render_puyallup.py -- "%OUT%" 64 > "render_puyallup.log" 2>&1
echo Finished %date% %time% >> "DONE - Puyallup bridge.txt"
pause
