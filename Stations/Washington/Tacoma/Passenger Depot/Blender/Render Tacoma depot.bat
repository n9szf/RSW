@echo off
rem Review renders of the Milwaukee Road Tacoma, Wash. passenger depot (9 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Tacoma depot renders.txt"
"%BL%" -b -P render_tacoma_depot.py -- "%~dp0..\OpenSCAD\Tacoma_Passenger_Depot.scad" "%OUT%" 64 > "render_tacoma_depot.log" 2>&1
echo Finished %date% %time% >> "DONE - Tacoma depot renders.txt"
pause
