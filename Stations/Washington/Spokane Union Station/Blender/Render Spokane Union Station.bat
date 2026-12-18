@echo off
rem Renders of Spokane Union Station: outside, waiting-room interior and cutaway, compressed kit model and full size (Rib Side Works, 17 Dec 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
set "SCAD=%~dp0..\OpenSCAD\Spokane_Union_Station.scad"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Spokane Union Station renders.txt"
type nul > "render_spokane_union_station.log"
for %%M in (compressed full) do for %%V in (outside interior cutaway) do "%BL%" -b -P render_spokane_union_station.py -- "%SCAD%" "%OUT%" 64 %%M %%V >> "render_spokane_union_station.log" 2>&1
echo Finished %date% %time% >> "DONE - Spokane Union Station renders.txt"
pause
