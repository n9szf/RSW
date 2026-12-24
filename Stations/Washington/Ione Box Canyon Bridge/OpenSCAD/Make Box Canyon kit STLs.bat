@echo off
rem Export the Box Canyon (Ione) bridge kit STLs for HO, O and G into ..\STL\<scale> (needs Python 3 and OpenSCAD)
cd /d "%~dp0"
for %%S in (HO O G) do python make_kit.py Box_Canyon_Bridge.scad "..\STL\%%S" %%S
pause
