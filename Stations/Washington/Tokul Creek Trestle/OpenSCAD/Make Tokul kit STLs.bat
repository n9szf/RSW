@echo off
rem Export the Tokul Creek trestle kit STLs (HO, O, G) - Rib Side Works 9 Dec 2026
cd /d "%~dp0"
for %%S in (HO O G) do (
  if not exist "..\STL\%%S" mkdir "..\STL\%%S"
  python make_kit.py "Tokul_Creek_Trestle.scad" "..\STL\%%S" %%S
)
echo Done %date% %time% > "DONE - Tokul kit STLs.txt"
pause
