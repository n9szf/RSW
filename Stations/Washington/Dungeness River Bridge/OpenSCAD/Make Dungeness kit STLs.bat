@echo off
rem Print STLs for the Dungeness River bridge PA-130 kit in HO, O and G (9 Dec 2026).
rem Double-click. Output: ..\STL\HO, ..\STL\O, ..\STL\G  (same pieces as the Building Instructions).
cd /d "%~dp0"
set "OSC=openscad"
if exist "C:\Program Files\OpenSCAD\openscad.com" set "OSC=C:\Program Files\OpenSCAD\openscad.com"
if exist "C:\Program Files (x86)\OpenSCAD\openscad.com" set "OSC=C:\Program Files (x86)\OpenSCAD\openscad.com"
if exist "C:\Program Files\OpenSCAD (Nightly)\openscad.com" set "OSC=C:\Program Files\OpenSCAD (Nightly)\openscad.com"
set "SRC=Dungeness_River_Bridge.scad"
echo Started %date% %time% > "..\DONE - Dungeness STLs.txt"
call :scale HO 87 3 0
call :scale O 48 6 0
call :scale G 29 12 1
echo Finished %date% %time% >> "..\DONE - Dungeness STLs.txt"
pause
goto :eof

rem :scale NAME SCALE PIECES HALVES(0/1)
:scale
set "N=%1" & set "SC=%2" & set "PC=%3" & set "HV=%4"
set "D=..\STL\%N%"
if not exist "%D%" mkdir "%D%"
for /L %%k in (1,1,%PC%) do call :pieces %%k
call :one portal portal 1 1 0 railroad
call :one bent bent 1 1 0 railroad
call :one pier pier 1 1 0 railroad
call :one span span 1 1 0 railroad
call :one trail_span span 1 1 0 trail
goto :eof

:pieces
set /a "KK=100+%1"
set "P2=%KK:~1%"
if "%HV%"=="1" (
  call :one truss_side_p%P2%_lower truss_side %PC% %1 1 railroad
  call :one truss_side_p%P2%_upper truss_side %PC% %1 2 railroad
) else call :one truss_side_p%P2% truss_side %PC% %1 0 railroad
call :one top_lateral_p%P2% top_lateral %PC% %1 0 railroad
call :one floor_p%P2% floor %PC% %1 0 railroad
call :one trail_floor_p%P2% floor %PC% %1 0 trail
call :one trail_railing_p%P2% railing %PC% %1 0 trail
goto :eof

rem :one NAME PART PIECES PIECE HALF ERA
:one
echo %N% %1
"%OSC%" -D SCALE=%SC% -D "PART=\"%2\"" -D PIECES=%3 -D PIECE=%4 -D HALF=%5 -D "ERA=\"%6\"" -o "%D%\Dungeness_%1_%N%.stl" "%SRC%" >> "%D%\make_stl.log" 2>&1
goto :eof
