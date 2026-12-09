@echo off
rem Export the Beverly bridge kit STLs for HO, O and G into ..\STL\<scale> (needs Python 3 and OpenSCAD on PATH)
cd /d "%~dp0"
for %%S in (HO O G) do python make_kit.py Beverly_Bridge.scad "..\STL\%%S" %%S
pause
