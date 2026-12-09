@echo off
rem Export the Snoqualmie River bridge FF-836 kit STLs for HO, O and G into ..\STL\<scale> (needs Python 3 and OpenSCAD on PATH)
cd /d "%~dp0"
for %%S in (HO O G) do python make_kit.py Snoqualmie_River_Bridge.scad "..\STL\%%S" %%S
pause
