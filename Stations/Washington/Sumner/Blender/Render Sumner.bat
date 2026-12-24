@echo off
rem Review renders of the Milwaukee Road Sumner, Wash. depot and yard (Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Sumner renders.txt"
"%BL%" -b -P render_sumner.py -- "%~dp0..\..\..\..\.." "%OUT%" 64 > "render_sumner.log" 2>&1
echo Finished %date% %time% >> "DONE - Sumner renders.txt"
pause
