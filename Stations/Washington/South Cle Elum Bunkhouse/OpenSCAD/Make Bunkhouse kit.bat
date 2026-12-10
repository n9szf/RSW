@echo off
rem Make the stand-alone kit files and every STL (HO, O, G) for the South Cle Elum bunkhouse (9 Dec 2026)
cd /d "%~dp0"
echo Started %date% %time% > "DONE - Bunkhouse kit.txt"
python make_kit.py "%~dp0.." HO,O,G 4 > "make_kit.log" 2>&1
echo Finished %date% %time% >> "DONE - Bunkhouse kit.txt"
pause
