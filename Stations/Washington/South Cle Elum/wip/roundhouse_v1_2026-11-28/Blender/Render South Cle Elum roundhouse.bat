@echo off
rem Review renders of the South Cle Elum roundhouse and turntable (28 Nov 2026)
cd /d "%~dp0"
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
set "OUT=%~dp0Renders\South Cle Elum"
if not exist "%OUT%" mkdir "%OUT%"
set "SHOTS=roundhouse"
echo Started %date% %time% > "DONE - South Cle Elum roundhouse.txt"
"%BL%" -b -P render_cle_elum_roundhouse.py -- "%~dp0.." "%OUT%" 64 > "render_cle_elum_roundhouse.log" 2>&1
echo Finished %date% %time% >> "DONE - South Cle Elum roundhouse.txt"
pause
