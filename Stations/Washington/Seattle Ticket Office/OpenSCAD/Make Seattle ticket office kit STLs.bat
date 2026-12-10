@echo off
rem Export the Seattle ticket office kit STLs for HO, O and G into ..\STL\<scale> (needs Python 3 and OpenSCAD)
cd /d "%~dp0"
for %%S in (HO O G) do python make_kit.py Seattle_Ticket_Office.scad "..\STL\%%S" %%S
pause
