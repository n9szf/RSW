// =====================================================================
//  MILWAUKEE ROAD - PLUMMER JUNCTION, ID DEPOT (February 1914 (large depot built with the Spokane line); an )
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Large rustic depot built February 1914 with the Spokane line [milwelectric.org (web)]; Photographed 5 Nov 1975 when slated to be torn down; vacant by end of Feb 1976 [milwelectric.org (web)]
//  ERA: as built.
//  ESTIMATE: every size, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: operator's office known from a photo; every room size ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 72, 0, 24, 13, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.4, 0, 2.8, 5.5, 3.0], [5.4, 1, 2.8, 5.5, 3.0], [14.6, 0, 2.8, 5.5, 3.0], [14.6, 1, 2.8, 5.5, 3.0], [27.0, 0, 2.8, 5.5, 3.0], [40.0, 0, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 2, 2.8, 5.5, 3.0]],
      doors  = [[10.0, 1, 3.5, 8, 0], [10.0, 0, 3.5, 8, 0], [40.0, 1, 5, 8, 1], [59.0, 1, 8, 8, 2], [59.0, 0, 8, 8, 2]],
      bays   = [[27, 1, 10, 3]],
      chims  = [[27.0, 12.0, 22.6], [10.0, 12.0, 22.6]],
      plat   = [-8, 88, 12, 0.4],
      rooms  = [[0, 20, 0], [20, 14, 1], [34, 12, 2], [46, 26, 3]]);
