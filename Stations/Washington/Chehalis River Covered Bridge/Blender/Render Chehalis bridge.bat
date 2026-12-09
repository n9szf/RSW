@echo off
rem Review renders of the Milwaukee Road Chehalis River covered bridge FF-682 (9 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0Renders\Chehalis River Covered Bridge"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Chehalis bridge.txt"
"%BL%" -b -P render_chehalis.py -- "%~dp0.." "%OUT%" 64 > "render_chehalis.log" 2>&1
echo Finished %date% %time% >> "DONE - Chehalis bridge.txt"
pause
