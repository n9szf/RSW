// =====================================================================
//  MILWAUKEE ROAD - MAZOMANIE, WI DEPOT (1857, Milwaukee & Mississippi RR; remodelled 1880; cut to 50 ft 1943; back to full size 1993)
//  Rib Side Works.  Rev 2, 23 Dec 2026 - REBUILT AT 100 FT (Tom, 22 Dec 2026) FROM PHOTOGRAPHS.  Rev 1 was a guessed 50 x 24 ft box, kept in Notes.
//  Evidence: street-end photographs 1915, 2005, 2010 and 2016; Street View Jun 2025 (track side); satellite view (roof about 98 x 51 ft).  No drawing found.
//  Length 100 ft from the published history; width 36 ft, heights and the street end scaled from the photographs, +/- 1 ft.
//  VERSION: the building after the 1880 remodelling (waiting rooms at the street end), which is also how it was restored.
//  ESTIMATE: spacing of the openings on the two long sides, the west end, rooms and the extent of the upper floor.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track from the WEST end, y = 0 south side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
LAP_Z0 = FLOOR + WAIN - 0.1;       // the lap siding starts above the painted band (24 Dec 2026)
// COLOURS: measured from the 2005-2016 photographs (white, blue-gray base and trim, dark red windows and doors).  The 1915 colours are not known.
COL_BODY  = "#D9DBDA";
COL_TRIM  = "#5F6F7E";
COL_SASH  = "#6E2A2C";
COL_DOOR  = "#8A2A30";
COL_ROOF  = "#66696B";
COL_BRICK = "#B3A68E";     // cream brick chimneys
FLOOR = 1.2; WAIN = 2.7; DEPOT_BRACKETS = false;
L = 100; W = 36; PL = 19.3; R = 0.477; OV = 7.6;
depot(blocks = [[0, L, 0, W, PL, R, 1, OV, 0]],
      wins  = [[7.3, 3, 3, 7, 3.6], [29, 3, 3, 7, 3.6], [8.5, 3, 3, 5.5, 14.4], [18.3, 3, 3, 5.5, 14.4], [27.9, 3, 3, 5.5, 14.4],      // street (east) end
               [95, 1, 3, 7, 3.6], [88.5, 1, 3, 7, 3.6], [82, 1, 3, 7, 3.6], [75, 1, 3, 7, 3.6], [53, 1, 3, 7, 3.6], [45, 1, 3, 7, 3.6], [37, 1, 3, 7, 3.6],
               [95, 0, 3, 7, 3.6], [88.5, 0, 3, 7, 3.6], [82, 0, 3, 7, 3.6], [75, 0, 3, 7, 3.6], [53, 0, 3, 7, 3.6], [45, 0, 3, 7, 3.6], [37, 0, 3, 7, 3.6],
               [8.5, 2, 3, 5.5, 14.4], [27.9, 2, 3, 5.5, 14.4]],
      doors = [[15.7, 3, 3.3, 8, 0], [20.6, 3, 3.3, 8, 0], [64, 1, 5, 8, 1], [64, 0, 5, 8, 1], [18, 1, 8, 8.5, 2], [18, 0, 8, 8.5, 2]],
      chims = [[40, 18, 32], [84, 18, 32]],
      rooms = [[0, 45, 3], [45, 14, 1], [59, 41, 0]],
      plat  = [-8, L + 8, 9, 0.4]);
// darker boarding below the window sills
paint("trim") difference() { fbox(-0.06, -0.06, 0.5, L + 0.12, W + 0.12, FLOOR + WAIN - 0.6); fbox(0.1, 0.1, 0, L - 0.2, W - 0.2, 6); }
// upper floor (crews lodged there), over the office and waiting rooms
if (DEPOT_INTERIOR && DEPOT_ROOF) paint("doors") fbox(45, WALL, 12.6, L - 45 - WALL, W - 2 * WALL, 0.5);
// raking boards on both ends, and the name board
if (DEPOT_ROOF) for (x = [-1.05, L + 0.65]) paint("trim") translate([0, 0, -ft(0.7)]) roof_solid(x, 0.4, -OV, W + 2 * OV, PL - OV * R, R, 1, 1.0);
paint("trim") fbox(L, 14.7, 12.1, 0.2, 7, 1.2);
paint("walls") fbox(L + 0.1, 14.9, 12.3, 0.18, 6.6, 0.8);
