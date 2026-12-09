@echo off
rem Print STLs for the Seabury bridge EE-70A kit in HO, O and G (9 Dec 2026).
rem Double-click. Output: ..\STL\HO, ..\STL\O, ..\STL\G  (same pieces as the Building Instructions).
cd /d "%~dp0"
set "OSC=openscad"
if exist "C:\Program Files\OpenSCAD\openscad.com" set "OSC=C:\Program Files\OpenSCAD\openscad.com"
if exist "C:\Program Files (x86)\OpenSCAD\openscad.com" set "OSC=C:\Program Files (x86)\OpenSCAD\openscad.com"
if exist "C:\Program Files\OpenSCAD (Nightly)\openscad.com" set "OSC=C:\Program Files\OpenSCAD (Nightly)\openscad.com"
set "SRC=Seabury_Bridge.scad"
echo Started %date% %time% > "..\DONE - Seabury STLs.txt"
if not exist "..\STL\HO" mkdir "..\STL\HO"
echo HO truss_side_p01
"%OSC%" -D SCALE=87 -D "PART=\"truss_side\"" -D PIECES=2 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_truss_side_p01_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO truss_side_p02
"%OSC%" -D SCALE=87 -D "PART=\"truss_side\"" -D PIECES=2 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_truss_side_p02_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO floor_p01
"%OSC%" -D SCALE=87 -D "PART=\"floor\"" -D PIECES=2 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_floor_p01_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO trail_floor_p01
"%OSC%" -D SCALE=87 -D "PART=\"floor\"" -D PIECES=2 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\HO\Seabury_trail_floor_p01_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO floor_p02
"%OSC%" -D SCALE=87 -D "PART=\"floor\"" -D PIECES=2 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_floor_p02_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO trail_floor_p02
"%OSC%" -D SCALE=87 -D "PART=\"floor\"" -D PIECES=2 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\HO\Seabury_trail_floor_p02_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO top_lateral_p01
"%OSC%" -D SCALE=87 -D "PART=\"top_lateral\"" -D PIECES=2 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_top_lateral_p01_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO top_lateral_p02
"%OSC%" -D SCALE=87 -D "PART=\"top_lateral\"" -D PIECES=2 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_top_lateral_p02_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO approach_w_p01_l1
"%OSC%" -D SCALE=87 -D "PART=\"approach_w\"" -D PIECES=2 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_approach_w_p01_l1_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO approach_w_p02_l1
"%OSC%" -D SCALE=87 -D "PART=\"approach_w\"" -D PIECES=2 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_approach_w_p02_l1_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO approach_e_p01_l1
"%OSC%" -D SCALE=87 -D "PART=\"approach_e\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_approach_e_p01_l1_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO pier_west_l1
"%OSC%" -D SCALE=87 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -D YSPLIT=0 -D MIRROR=false -o "..\STL\HO\Seabury_pier_west_l1_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO pier_east_l1
"%OSC%" -D SCALE=87 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -D YSPLIT=0 -D MIRROR=true -o "..\STL\HO\Seabury_pier_east_l1_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO sway
"%OSC%" -D SCALE=87 -D "PART=\"sway\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_sway_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO portal
"%OSC%" -D SCALE=87 -D "PART=\"portal\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_portal_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO shoe
"%OSC%" -D SCALE=87 -D "PART=\"shoe\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_shoe_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO railing
"%OSC%" -D SCALE=87 -D "PART=\"railing\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_railing_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO int_bent
"%OSC%" -D SCALE=87 -D "PART=\"int_bent\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_int_bent_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
echo HO int_span
"%OSC%" -D SCALE=87 -D "PART=\"int_span\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\HO\Seabury_int_span_HO.stl" "%SRC%" >> "..\STL\HO\make_stl.log" 2>&1
if not exist "..\STL\O" mkdir "..\STL\O"
echo O truss_side_p01
"%OSC%" -D SCALE=48 -D "PART=\"truss_side\"" -D PIECES=4 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_truss_side_p01_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O truss_side_p02
"%OSC%" -D SCALE=48 -D "PART=\"truss_side\"" -D PIECES=4 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_truss_side_p02_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O truss_side_p03
"%OSC%" -D SCALE=48 -D "PART=\"truss_side\"" -D PIECES=4 -D PIECE=3 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_truss_side_p03_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O truss_side_p04
"%OSC%" -D SCALE=48 -D "PART=\"truss_side\"" -D PIECES=4 -D PIECE=4 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_truss_side_p04_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O floor_p01
"%OSC%" -D SCALE=48 -D "PART=\"floor\"" -D PIECES=4 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_floor_p01_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O trail_floor_p01
"%OSC%" -D SCALE=48 -D "PART=\"floor\"" -D PIECES=4 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\O\Seabury_trail_floor_p01_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O floor_p02
"%OSC%" -D SCALE=48 -D "PART=\"floor\"" -D PIECES=4 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_floor_p02_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O trail_floor_p02
"%OSC%" -D SCALE=48 -D "PART=\"floor\"" -D PIECES=4 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\O\Seabury_trail_floor_p02_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O floor_p03
"%OSC%" -D SCALE=48 -D "PART=\"floor\"" -D PIECES=4 -D PIECE=3 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_floor_p03_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O trail_floor_p03
"%OSC%" -D SCALE=48 -D "PART=\"floor\"" -D PIECES=4 -D PIECE=3 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\O\Seabury_trail_floor_p03_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O floor_p04
"%OSC%" -D SCALE=48 -D "PART=\"floor\"" -D PIECES=4 -D PIECE=4 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_floor_p04_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O trail_floor_p04
"%OSC%" -D SCALE=48 -D "PART=\"floor\"" -D PIECES=4 -D PIECE=4 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\O\Seabury_trail_floor_p04_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O top_lateral_p01
"%OSC%" -D SCALE=48 -D "PART=\"top_lateral\"" -D PIECES=3 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_top_lateral_p01_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O top_lateral_p02
"%OSC%" -D SCALE=48 -D "PART=\"top_lateral\"" -D PIECES=3 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_top_lateral_p02_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O top_lateral_p03
"%OSC%" -D SCALE=48 -D "PART=\"top_lateral\"" -D PIECES=3 -D PIECE=3 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_top_lateral_p03_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O approach_w_p01_l1
"%OSC%" -D SCALE=48 -D "PART=\"approach_w\"" -D PIECES=3 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_approach_w_p01_l1_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O approach_w_p02_l1
"%OSC%" -D SCALE=48 -D "PART=\"approach_w\"" -D PIECES=3 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_approach_w_p02_l1_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O approach_w_p03_l1
"%OSC%" -D SCALE=48 -D "PART=\"approach_w\"" -D PIECES=3 -D PIECE=3 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_approach_w_p03_l1_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O approach_e_p01_l1
"%OSC%" -D SCALE=48 -D "PART=\"approach_e\"" -D PIECES=2 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_approach_e_p01_l1_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O approach_e_p02_l1
"%OSC%" -D SCALE=48 -D "PART=\"approach_e\"" -D PIECES=2 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_approach_e_p02_l1_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O pier_west_l1
"%OSC%" -D SCALE=48 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=2 -D LEVEL=1 -D YSPLIT=0 -D MIRROR=false -o "..\STL\O\Seabury_pier_west_l1_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O pier_east_l1
"%OSC%" -D SCALE=48 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=2 -D LEVEL=1 -D YSPLIT=0 -D MIRROR=true -o "..\STL\O\Seabury_pier_east_l1_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O pier_west_l2
"%OSC%" -D SCALE=48 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=2 -D LEVEL=2 -D YSPLIT=0 -D MIRROR=false -o "..\STL\O\Seabury_pier_west_l2_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O pier_east_l2
"%OSC%" -D SCALE=48 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=2 -D LEVEL=2 -D YSPLIT=0 -D MIRROR=true -o "..\STL\O\Seabury_pier_east_l2_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O sway
"%OSC%" -D SCALE=48 -D "PART=\"sway\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_sway_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O portal
"%OSC%" -D SCALE=48 -D "PART=\"portal\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_portal_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O shoe
"%OSC%" -D SCALE=48 -D "PART=\"shoe\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_shoe_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O railing
"%OSC%" -D SCALE=48 -D "PART=\"railing\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_railing_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O int_bent
"%OSC%" -D SCALE=48 -D "PART=\"int_bent\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_int_bent_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
echo O int_span
"%OSC%" -D SCALE=48 -D "PART=\"int_span\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\O\Seabury_int_span_O.stl" "%SRC%" >> "..\STL\O\make_stl.log" 2>&1
if not exist "..\STL\G" mkdir "..\STL\G"
echo G truss_side_p01_lower
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=1 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_truss_side_p01_lower_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p01_upper
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=1 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_truss_side_p01_upper_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p02_lower
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=2 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_truss_side_p02_lower_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p02_upper
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=2 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_truss_side_p02_upper_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p03_lower
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=3 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_truss_side_p03_lower_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p03_upper
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=3 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_truss_side_p03_upper_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p04_lower
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=4 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_truss_side_p04_lower_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p04_upper
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=4 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_truss_side_p04_upper_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p05_lower
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=5 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_truss_side_p05_lower_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p05_upper
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=5 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_truss_side_p05_upper_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p06_lower
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=6 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_truss_side_p06_lower_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G truss_side_p06_upper
"%OSC%" -D SCALE=29 -D "PART=\"truss_side\"" -D PIECES=6 -D PIECE=6 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_truss_side_p06_upper_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G floor_p01
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_floor_p01_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G trail_floor_p01
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\G\Seabury_trail_floor_p01_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G floor_p02
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_floor_p02_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G trail_floor_p02
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\G\Seabury_trail_floor_p02_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G floor_p03
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=3 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_floor_p03_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G trail_floor_p03
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=3 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\G\Seabury_trail_floor_p03_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G floor_p04
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=4 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_floor_p04_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G trail_floor_p04
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=4 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\G\Seabury_trail_floor_p04_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G floor_p05
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=5 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_floor_p05_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G trail_floor_p05
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=5 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\G\Seabury_trail_floor_p05_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G floor_p06
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=6 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_floor_p06_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G trail_floor_p06
"%OSC%" -D SCALE=29 -D "PART=\"floor\"" -D PIECES=6 -D PIECE=6 -D LEVELS=1 -D LEVEL=1 -D "ERA=\"trail\"" -o "..\STL\G\Seabury_trail_floor_p06_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G top_lateral_p01
"%OSC%" -D SCALE=29 -D "PART=\"top_lateral\"" -D PIECES=4 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_top_lateral_p01_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G top_lateral_p02
"%OSC%" -D SCALE=29 -D "PART=\"top_lateral\"" -D PIECES=4 -D PIECE=2 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_top_lateral_p02_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G top_lateral_p03
"%OSC%" -D SCALE=29 -D "PART=\"top_lateral\"" -D PIECES=4 -D PIECE=3 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_top_lateral_p03_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G top_lateral_p04
"%OSC%" -D SCALE=29 -D "PART=\"top_lateral\"" -D PIECES=4 -D PIECE=4 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_top_lateral_p04_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_w_p01_l1
"%OSC%" -D SCALE=29 -D "PART=\"approach_w\"" -D PIECES=4 -D PIECE=1 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_approach_w_p01_l1_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_w_p01_l2
"%OSC%" -D SCALE=29 -D "PART=\"approach_w\"" -D PIECES=4 -D PIECE=1 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_approach_w_p01_l2_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_w_p02_l1
"%OSC%" -D SCALE=29 -D "PART=\"approach_w\"" -D PIECES=4 -D PIECE=2 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_approach_w_p02_l1_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_w_p02_l2
"%OSC%" -D SCALE=29 -D "PART=\"approach_w\"" -D PIECES=4 -D PIECE=2 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_approach_w_p02_l2_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_w_p03_l1
"%OSC%" -D SCALE=29 -D "PART=\"approach_w\"" -D PIECES=4 -D PIECE=3 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_approach_w_p03_l1_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_w_p03_l2
"%OSC%" -D SCALE=29 -D "PART=\"approach_w\"" -D PIECES=4 -D PIECE=3 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_approach_w_p03_l2_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_w_p04_l1
"%OSC%" -D SCALE=29 -D "PART=\"approach_w\"" -D PIECES=4 -D PIECE=4 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_approach_w_p04_l1_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_w_p04_l2
"%OSC%" -D SCALE=29 -D "PART=\"approach_w\"" -D PIECES=4 -D PIECE=4 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_approach_w_p04_l2_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_e_p01_l1
"%OSC%" -D SCALE=29 -D "PART=\"approach_e\"" -D PIECES=3 -D PIECE=1 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_approach_e_p01_l1_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_e_p01_l2
"%OSC%" -D SCALE=29 -D "PART=\"approach_e\"" -D PIECES=3 -D PIECE=1 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_approach_e_p01_l2_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_e_p02_l1
"%OSC%" -D SCALE=29 -D "PART=\"approach_e\"" -D PIECES=3 -D PIECE=2 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_approach_e_p02_l1_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_e_p02_l2
"%OSC%" -D SCALE=29 -D "PART=\"approach_e\"" -D PIECES=3 -D PIECE=2 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_approach_e_p02_l2_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_e_p03_l1
"%OSC%" -D SCALE=29 -D "PART=\"approach_e\"" -D PIECES=3 -D PIECE=3 -D LEVELS=2 -D LEVEL=1 -o "..\STL\G\Seabury_approach_e_p03_l1_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G approach_e_p03_l2
"%OSC%" -D SCALE=29 -D "PART=\"approach_e\"" -D PIECES=3 -D PIECE=3 -D LEVELS=2 -D LEVEL=2 -o "..\STL\G\Seabury_approach_e_p03_l2_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_west_l1_south
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=1 -D YSPLIT=1 -D MIRROR=false -o "..\STL\G\Seabury_pier_west_l1_south_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_east_l1_south
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=1 -D YSPLIT=1 -D MIRROR=true -o "..\STL\G\Seabury_pier_east_l1_south_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_west_l1_north
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=1 -D YSPLIT=2 -D MIRROR=false -o "..\STL\G\Seabury_pier_west_l1_north_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_east_l1_north
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=1 -D YSPLIT=2 -D MIRROR=true -o "..\STL\G\Seabury_pier_east_l1_north_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_west_l2_south
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=2 -D YSPLIT=1 -D MIRROR=false -o "..\STL\G\Seabury_pier_west_l2_south_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_east_l2_south
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=2 -D YSPLIT=1 -D MIRROR=true -o "..\STL\G\Seabury_pier_east_l2_south_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_west_l2_north
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=2 -D YSPLIT=2 -D MIRROR=false -o "..\STL\G\Seabury_pier_west_l2_north_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_east_l2_north
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=2 -D YSPLIT=2 -D MIRROR=true -o "..\STL\G\Seabury_pier_east_l2_north_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_west_l3_south
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=3 -D YSPLIT=1 -D MIRROR=false -o "..\STL\G\Seabury_pier_west_l3_south_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_east_l3_south
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=3 -D YSPLIT=1 -D MIRROR=true -o "..\STL\G\Seabury_pier_east_l3_south_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_west_l3_north
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=3 -D YSPLIT=2 -D MIRROR=false -o "..\STL\G\Seabury_pier_west_l3_north_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G pier_east_l3_north
"%OSC%" -D SCALE=29 -D "PART=\"pier\"" -D PIECES=1 -D PIECE=1 -D LEVELS=3 -D LEVEL=3 -D YSPLIT=2 -D MIRROR=true -o "..\STL\G\Seabury_pier_east_l3_north_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G sway
"%OSC%" -D SCALE=29 -D "PART=\"sway\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_sway_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G portal
"%OSC%" -D SCALE=29 -D "PART=\"portal\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_portal_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G shoe
"%OSC%" -D SCALE=29 -D "PART=\"shoe\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_shoe_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G railing
"%OSC%" -D SCALE=29 -D "PART=\"railing\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_railing_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G int_bent
"%OSC%" -D SCALE=29 -D "PART=\"int_bent\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_int_bent_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo G int_span
"%OSC%" -D SCALE=29 -D "PART=\"int_span\"" -D PIECES=1 -D PIECE=1 -D LEVELS=1 -D LEVEL=1 -o "..\STL\G\Seabury_int_span_G.stl" "%SRC%" >> "..\STL\G\make_stl.log" 2>&1
echo Finished %date% %time% >> "..\DONE - Seabury STLs.txt"
pause
