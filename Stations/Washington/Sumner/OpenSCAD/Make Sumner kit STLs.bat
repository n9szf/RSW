@echo off
rem Remake the Sumner stand-alone kit files and every STL (needs Python 3 and OpenSCAD on the PATH)
cd /d "%~dp0"
python make_kit.py stl > make_kit.log 2>&1
type make_kit.log
pause
