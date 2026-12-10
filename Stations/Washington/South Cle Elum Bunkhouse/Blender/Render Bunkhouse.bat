@echo off
rem Review renders of the South Cle Elum trainmen's bunkhouse: outside, inn colours, roof off, ground floor, dollhouse (9 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
set "SCAD=%~dp0..\OpenSCAD\South_Cle_Elum_Bunkhouse.scad"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Bunkhouse renders.txt"
"%BL%" -b -P render_bunkhouse.py -- "%SCAD%" "%OUT%" 64 > "render_bunkhouse.log" 2>&1
echo Finished %date% %time% >> "DONE - Bunkhouse renders.txt"
pause
