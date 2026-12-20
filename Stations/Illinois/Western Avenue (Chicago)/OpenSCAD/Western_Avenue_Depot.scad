// =====================================================================
//  MILWAUKEE ROAD - WESTERN AVENUE (CHICAGO), IL DEPOT (station opened 1900 (Wikipedia); build date of the present brick depot unknown)
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: none found
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 30 x 18 ft ESTIMATE) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: brick (colour from the sources: unknown (brick)), dark gray trim
depot(blocks = [[0.0, 30.0, 0, 18.0, 12.5, 0.5, 0, 2.5, 2]],
      pavs   = [],
      wins   = [[6.7, 0, 2.8, 5.5, 3.0], [6.7, 1, 2.8, 5.5, 3.0], [13.3, 0, 2.8, 5.5, 3.0], [13.3, 1, 2.8, 5.5, 3.0], [25.0, 0, 2.8, 5.5, 3.0], [5.3999999999999995, 2, 2.8, 5.5, 3.0], [12.6, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0]],
      bays   = [],
      chims  = [[10.0, 9.0, 20.0], [25.0, 9.0, 20.0]],
      plat   = [-8, 46.0, 12, 0.4],
      rooms  = [[0.0, 20.0, 0], [20.0, 10.0, 1]]);
