@echo off
rem Export the Seattle Union Station kit STLs (compressed model) for HO, O and G into ..\STL\<scale> (needs Python 3 and OpenSCAD on PATH)
rem For the full-size model add "full" after the scale, e.g.  python make_kit.py Seattle_Union_Station.scad "..\STL\HO full" HO full
cd /d "%~dp0"
for %%S in (HO O G) do python make_kit.py Seattle_Union_Station.scad "..\STL\%%S" %%S
pause
