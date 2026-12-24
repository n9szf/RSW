@echo off
rem Review renders of the Milwaukee Road Pend Oreille River bridge at Box Canyon near Ione (Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Box Canyon bridge.txt"
"%BL%" -b -P render_box_canyon_bridge.py -- "%OUT%" 64 > "render_box_canyon_bridge.log" 2>&1
echo Finished %date% %time% >> "DONE - Box Canyon bridge.txt"
pause
