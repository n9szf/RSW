// =====================================================================
//  MILWAUKEE ROAD - EVANSTON, IL FREIGHT HOUSE
//  Rib Side Works, nightly buildings 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found; the 1919 ICC valuation photograph (MPL MilwRoad 7335) has not been examined yet.
//  Built: unknown - standing by 1919 (ICC valuation photo, MPL 7335).
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: 1919-1943 (freight only; the timetables of 1943 and 1953 list Evanston as a freight station).
//  ESTIMATE: size 60 x 24 ft, plate 14 ft, roof pitch, every opening, room lengths, colours, floor height.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour photo checked)
FLOOR = 3.5;   // floor above grade, ft (ESTIMATE)
depot(blocks = [[0, 60, 0, 24, 14, 0.4, 1, 1.5, 0]],
      pavs   = [],
      wins   = [[6.0, 0, 2.8, 5.5, 6.0], [6.0, 1, 2.8, 5.5, 6.0], [12.0, 3, 2.8, 5.5, 6.0]],
      doors  = [[24.0, 0, 8, 8, 2], [48.0, 0, 8, 8, 2], [24.0, 1, 8, 8, 2], [48.0, 1, 8, 8, 2]],
      bays   = [],
      chims  = [[6.0, 12.0, 21.8]],
      plat   = [-4, 68, 8, 3.2],
      rooms  = [[0, 12, 1], [12, 48, 3]]);
