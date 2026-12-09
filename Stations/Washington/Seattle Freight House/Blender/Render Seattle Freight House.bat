@echo off
rem Seattle, Wash. Milwaukee Road freight house - review stills (Rib Side Works, 9 Dec 2026)
cd /d "%~dp0"
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "START=%DATE% %TIME%"
if not exist "..\Renders" mkdir "..\Renders"
"%BL%" -b -P render_seattle_freight_house.py -- "%~dp0.." "%~dp0..\Renders" 64 > "..\Renders\render_seattle_freight_house.log" 2>&1
echo Started %START% > "DONE - Render Seattle Freight House.txt"
echo Finished %DATE% %TIME% >> "DONE - Render Seattle Freight House.txt"
echo Done. Pictures are in Seattle Freight House\Renders
pause
