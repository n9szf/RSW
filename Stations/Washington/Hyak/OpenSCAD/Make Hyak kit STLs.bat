@echo off
rem Print STLs for the Hyak Substation No. 25 kit in HO, O and G (8 Dec 2026).
rem Double-click. Each part is cut into 240 mm tiles; empty tiles are skipped by OpenSCAD.
rem Output: ..\STL\HO, ..\STL\O, ..\STL\G
cd /d "%~dp0"
set "OSC=openscad"
if exist "C:\Program Files (x86)\OpenSCAD\openscad.com" set "OSC=C:\Program Files (x86)\OpenSCAD\openscad.com"
set "SRC=Hyak_Substation_25.scad"
echo Started %date% %time% > "..\DONE - Hyak STLs.txt"
call :scale HO 87 2 2 2 1 1 1 1 1 1 1 1 1
call :scale O 48 3 3 3 2 2 2 2 2 2 1 2 1
call :scale G 29 4 5 4 3 2 3 3 2 3 1 2 1
rem interior equipment (9 Dec 2026): part nx ny per scale
call :inner HO 87 1 1 1 1 1 1 1 1 1 1 1 1 1 1
call :inner O 48 1 1 1 1 1 1 1 1 1 1 1 2 2 1
call :inner G 29 1 2 1 1 1 1 2 1 2 1 1 3 3 1
echo Finished %date% %time% >> "..\DONE - Hyak STLs.txt"
pause
goto :eof

rem :scale NAME SCALE  walls nx ny  roof_ht nx ny  roof_mg nx ny  details nx ny  hframe nx ny  pole nx ny
:scale
set "N=%1" & set "SC=%2"
set "D=..\STL\%N%"
if not exist "%D%" mkdir "%D%"
call :part walls %3 %4
call :part roof_ht %5 %6
call :part roof_mg %7 %8
shift & shift & shift & shift & shift & shift & shift & shift
call :part details %1 %2
call :part hframe %3 %4
call :part pole %5 %6
goto :eof

:part
set /a "MX=%2-1" & set /a "MY=%3-1"
for /L %%i in (0,1,%MX%) do for /L %%j in (0,1,%MY%) do (
  echo %N% %1 tile %%i%%j
  "%OSC%" -D SCALE=%SC% -D "PART=\"%1\"" -D "TILE=[%%i,%%j]" -o "%D%\Hyak_Substation_%1_%N%_tile%%i%%j.stl" "%SRC%" >> "%D%\make_stl.log" 2>&1
)
goto :eof
:inner
set "N=%1" & set "SC=%2"
set "D=..\STL\%N%"
if not exist "%D%" mkdir "%D%"
call :part mgset %3 %4
call :part transformer %5 %6
call :part breaker %7 %8
shift & shift & shift & shift & shift & shift & shift & shift
call :part switchboard %1 %2
call :part crane %3 %4
call :part runway %5 %6
call :part busframe %7 %8
goto :eof
