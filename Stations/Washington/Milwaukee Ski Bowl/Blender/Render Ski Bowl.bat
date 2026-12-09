@echo off
rem Review renders of the Milwaukee Road Ski Bowl lodge, Hyak (9 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "..\DONE - Ski Bowl renders.txt"
"%BL%" -b -P render_ski_bowl.py -- "%~dp0..\..\..\..\.." "%OUT%" 64 > "render_ski_bowl.log" 2>&1
echo Finished %date% %time% >> "..\DONE - Ski Bowl renders.txt"
pause
