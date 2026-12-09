@echo off
rem Export the Hansen Creek trestle kit STLs for HO, O and G into ..\STL\<scale> (needs Python 3 and OpenSCAD)
cd /d "%~dp0"
for %%S in (HO O G) do python make_kit.py Hansen_Creek_Trestle.scad "..\STL\%%S" %%S
pause
