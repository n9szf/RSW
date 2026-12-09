@echo off
rem Review renders of the Milwaukee Road Snoqualmie River bridge FF-836 near North Bend (9 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Snoqualmie bridge.txt"
"%BL%" -b -P render_snoqualmie_bridge.py -- "%OUT%" 64 > "render_snoqualmie_bridge.log" 2>&1
echo Finished %date% %time% >> "DONE - Snoqualmie bridge.txt"
pause
