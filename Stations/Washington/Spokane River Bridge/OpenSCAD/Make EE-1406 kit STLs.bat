@echo off
rem Print STLs for the Spokane River bridge EE-1406 kit in HO, O and G (9 Dec 2026). Double-click.
rem Needs OpenSCAD and Python. Output: ..\STL\HO, ..\STL\O, ..\STL\G (the same pieces as the Building Instructions).
cd /d "%~dp0"
set "OSC=openscad"
if exist "C:\Program Files\OpenSCAD\openscad.com" set "OSC=C:\Program Files\OpenSCAD\openscad.com"
if exist "C:\Program Files\OpenSCAD (Nightly)\openscad.com" set "OSC=C:\Program Files\OpenSCAD (Nightly)\openscad.com"
echo Started %date% %time% > "..\DONE - EE-1406 STLs.txt"
python make_kit.py "%OSC%" "..\STL" > make_kit.log 2>&1
echo Finished %date% %time% >> "..\DONE - EE-1406 STLs.txt"
pause
