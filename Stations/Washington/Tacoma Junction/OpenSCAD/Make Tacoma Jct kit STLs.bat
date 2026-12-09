@echo off
rem Print STLs for the Tacoma Junction Substation No. 28 kit in HO, O and G (9 Dec 2026).
rem Double-click. Each part is cut into 240 mm tiles; empty tiles are skipped.
rem Output: ..\STL\HO, ..\STL\O, ..\STL\G   (the cloud already made a full set on 9 Dec 2026)
cd /d "%~dp0"
set "OSC=openscad"
if exist "C:\Program Files (x86)\OpenSCAD\openscad.com" set "OSC=C:\Program Files (x86)\OpenSCAD\openscad.com"
if exist "C:\Program Files\OpenSCAD\openscad.com" set "OSC=C:\Program Files\OpenSCAD\openscad.com"
set "SRC=Tacoma_Junction_Substation_28.scad"
echo Started %date% %time% > "..\DONE - Tacoma Jct STLs.txt"
rem          name scale walls  roof_ht roof_mg details sign_l sign_r   (tiles nx ny each)
call :scale HO 87  2 2  2 1  1 1  1 1  1 1  1 1
call :scale O  48  3 3  3 1  2 2  1 1  2 2  2 2
call :scale G  29  4 4  4 2  3 2  1 1  2 3  2 3
echo Finished %date% %time% >> "..\DONE - Tacoma Jct STLs.txt"
pause
goto :eof

:scale
set "N=%1" & set "SC=%2"
set "D=..\STL\%N%"
if not exist "%D%" mkdir "%D%"
call :part walls %3 %4
call :part roof_ht %5 %6
call :part roof_mg %7 %8
shift & shift & shift & shift & shift & shift & shift & shift
call :part details %1 %2
call :part sign_l %3 %4
call :part sign_r %5 %6
goto :eof

:part
set /a "MX=%2-1" & set /a "MY=%3-1"
for /L %%i in (0,1,%MX%) do for /L %%j in (0,1,%MY%) do (
  echo %N% %1 tile %%i%%j
  "%OSC%" -D SCALE=%SC% -D "PART=\"%1\"" -D "TILE=[%%i,%%j]" -o "%D%\Tacoma_Jct_Sub28_%1_%N%_tile%%i%%j.stl" "%SRC%" >> "%D%\make_stl.log" 2>&1
)
goto :eof
