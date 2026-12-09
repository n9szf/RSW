@echo off
rem Review renders of the Milwaukee Road Tacoma Tideflats shop buildings (9 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "RSW=%~dp0..\..\..\..\..\.."
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Tideflats renders.txt"
"%BL%" -b -P render_tideflats.py -- "%RSW%" "%OUT%" 64 > "render_tideflats.log" 2>&1
echo Finished %date% %time% >> "DONE - Tideflats renders.txt"
pause
