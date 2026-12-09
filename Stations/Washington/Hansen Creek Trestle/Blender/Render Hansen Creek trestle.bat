@echo off
rem Review renders of the Milwaukee Road Hansen Creek trestle (9 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Hansen Creek trestle.txt"
"%BL%" -b -P render_hansen_creek.py -- "%~dp0..\..\..\..\.." "%OUT%" 64 > "render_hansen_creek.log" 2>&1
echo Finished %date% %time% >> "DONE - Hansen Creek trestle.txt"
pause
