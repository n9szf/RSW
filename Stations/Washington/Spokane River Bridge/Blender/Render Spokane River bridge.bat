@echo off
rem Review renders of the Spokane River bridge EE-1406 (9 Dec 2026). Double-click.
cd /d "%~dp0"
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
echo Started %date% %time% > "..\DONE - Spokane River bridge renders.txt"
"%BL%" -b -P render_spokane_river_bridge.py -- "%~dp0..\..\..\..\.." "%~dp0..\Renders" 128 > render_log.txt 2>&1
echo Finished %date% %time% >> "..\DONE - Spokane River bridge renders.txt"
pause
