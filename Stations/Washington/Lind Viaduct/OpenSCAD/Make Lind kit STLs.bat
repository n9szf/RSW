@echo off
rem Re-export every Lind viaduct kit STL (HO, O, G), whole bridge
cd /d "%~dp0"
for %%S in (HO O G) do python make_kit.py Lind_Viaduct.scad "..\STL\%%S" %%S full
pause
