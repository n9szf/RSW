@echo off
rem Review renders of the CM and PS Seattle city ticket office storefront (9 Dec 2026): outside, interior and cutaway
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0..\Renders"
if not exist "%OUT%" mkdir "%OUT%"
echo Started %date% %time% > "DONE - Seattle ticket office renders.txt"
for %%V in (outside interior cutaway) do "%BL%" -b -P render_seattle_ticket_office.py -- "%~dp0..\OpenSCAD\Seattle_Ticket_Office.scad" "%OUT%" 64 %%V >> "render_seattle_ticket_office.log" 2>&1
echo Finished %date% %time% >> "DONE - Seattle ticket office renders.txt"
pause
