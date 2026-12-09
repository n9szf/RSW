@echo off
rem Review renders of the Milwaukee Road Lind viaduct (9 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Lind viaduct.txt"
"%BL%" -b -P render_lind.py -- "%~dp0..\..\..\..\.." "%OUT%" 64 > "render_lind.log" 2>&1
echo Finished %date% %time% >> "DONE - Lind viaduct.txt"
pause
