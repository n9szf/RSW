// =====================================================================
//  MILWAUKEE ROAD - PRESTON, IA DEPOT (1884-1890 (company drawing dated 1884; 1890))
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: Preston got its start in 1870 after the railroad was built through the area [Wikipedia, Preston, Iowa (web)]; Named for founder I. M. Preston [Wikipedia (web)]
//  ERA: as built.
//  ESTIMATE: heights, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (MPL has a 24 x 80 "Ottumwa Line" station drawing used at Preston; plan not seen).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 80, 0, 24, 13, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.94, 0, 2.8, 5.5, 3.0], [5.94, 1, 2.8, 5.5, 3.0], [16.06, 0, 2.8, 5.5, 3.0], [16.06, 1, 2.8, 5.5, 3.0], [28.0, 0, 2.8, 5.5, 3.0], [40.0, 0, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 2, 2.8, 5.5, 3.0]],
      doors  = [[11.0, 1, 3.5, 8, 0], [11.0, 0, 3.5, 8, 0], [40.0, 1, 5, 8, 1], [63.0, 1, 8, 8, 2], [63.0, 0, 8, 8, 2]],
      bays   = [[28, 1, 10, 3]],
      chims  = [[28.0, 12.0, 22.6], [11.0, 12.0, 22.6]],
      plat   = [-8, 96, 12, 0.4],
      rooms  = [[0, 22, 0], [22, 12, 1], [34, 12, 2], [46, 34, 3]]);
