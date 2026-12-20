// =====================================================================
//  MILWAUKEE ROAD - ENUMCLAW, WA DEPOT (about 1910-11 (Enumclaw Branch track laid Oct-Nov 1910; buildings erected after track))
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: one-storey frame depot, 24 ft x about 95-98 ft (valuation report; OCR reads '9S'); standard plan not named
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 95 x 24 ft from the sources) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 95.0, 0, 24.0, 12.5, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[51.5, 0, 2.8, 5.5, 3.0], [68.8, 0, 2.8, 5.5, 3.0], [68.8, 1, 2.8, 5.5, 3.0], [77.5, 0, 2.8, 5.5, 3.0], [77.5, 1, 2.8, 5.5, 3.0], [86.2, 0, 2.8, 5.5, 3.0], [86.2, 1, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[21.5, 1, 8, 8, 2], [21.5, 0, 8, 8, 2], [63.5, 1, 3.5, 8, 0], [63.5, 0, 3.5, 8, 0]],
      bays   = [],
      chims  = [[51.5, 12.0, 22.1], [77.5, 12.0, 22.1]],
      plat   = [-8, 111.0, 12, 0.4],
      rooms  = [[0.0, 43.0, 3], [43.0, 17.0, 1], [60.0, 35.0, 0]]);
