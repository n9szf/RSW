@echo off
rem Export the Puyallup River bridge FF-276 kit STLs for HO, O and G into ..\STL\<scale> (needs Python 3 and OpenSCAD)
cd /d "%~dp0"
python make_kit.py Puyallup_River_Bridge.scad ..\STL HO O G
pause
