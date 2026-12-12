@echo off
rem ================================================================
rem  Rib Side Works - Render Milwaukee Shops.bat
rem  Renders the Milwaukee Road Shops layout study in Blender.
rem  Double-click to run. Each picture is saved as soon as it is done,
rem  so closing this window early loses nothing already finished.
rem  Add  --test  after the .bat name for a quick 960x540 camera check.
rem ================================================================
setlocal
cd /d "%~dp0"
title RSW - Milwaukee Shops renders
echo.
echo  ==============================================================
echo    RIB SIDE WORKS  -  MILWAUKEE ROAD SHOPS  (1947 layout study)
echo  ==============================================================
echo.
echo  Folder   : %CD%
echo  Started  : %DATE% %TIME%
echo.
echo  [1/4] Looking for Blender ...
set "BL="
for /d %%B in ("C:\Program Files\Blender Foundation\Blender*") do set "BL=%%B\blender.exe"
if not defined BL (
  echo  !! Blender was not found under C:\Program Files\Blender Foundation
  echo  !! Install Blender or tell Claude where it lives.
  pause
  exit /b 1
)
echo        Found: %BL%
echo.
echo  [2/4] Checking files ...
if not exist "milwaukee_shops.scad" ( echo  !! milwaukee_shops.scad is missing & pause & exit /b 1 )
if not exist "render_shops.py"     ( echo  !! render_shops.py is missing & pause & exit /b 1 )
echo        milwaukee_shops.scad  OK
echo        render_shops.py       OK
if exist "DONE - Milwaukee Shops renders.txt" del "DONE - Milwaukee Shops renders.txt"
echo.
echo  [3/4] Rendering 5 views at 3840x2160, 128 samples.
echo        Expect roughly 7-20 minutes per view on Shops.
echo        Pictures go to: %CD%\Renders\Shops
echo        Full log: render_shops_log.txt
echo.
"%BL%" -b -P render_shops.py -- %* > render_shops_log.txt 2>&1
if errorlevel 1 (
  echo  !! Blender reported an error. Last lines of the log:
  powershell -NoProfile -Command "Get-Content 'render_shops_log.txt' -Tail 15"
  echo.
  echo  Tell Claude: the Milwaukee Shops render failed.
  pause
  exit /b 1
)
echo.
echo  [4/4] Finished : %DATE% %TIME%
echo        Pictures made:
dir /b "Renders\Shops\*.png"
echo.
echo  ==============================================================
echo    DONE.  Tell Claude the Milwaukee Shops renders are finished.
echo  ==============================================================
pause
