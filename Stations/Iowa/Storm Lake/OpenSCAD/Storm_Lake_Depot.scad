// =====================================================================
//  MILWAUKEE ROAD - STORM LAKE, IA DEPOT (about 1899-1900)
//  Rib Side Works, nightly buildings 2026-12-16 (evening run).  FIRST SHAPE MODEL on the shared builder (no plan seen) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: CM&StP extended a branch from Rockwell City to Sac City and completed it to Storm Lake in 1899 [Hart, History of Sac County 1914, ch. XV (web)]; Company drawings of 1900 list Storm Lake for a 24x64 depot and a 24x60 freight house [MPL Milwaukee Road Archives]
//  ERA: as built.
//  ESTIMATE: heights, plate height, roof form unless named in the README, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE (MPL lists a 24 x 64 standard depot and a separate 24 x 60 freight house of 1900; plan not seen).
//  Shared builder ../../../_common/rsw_depot.scad (x along the track,
//  y = 0 town side, track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 64, 0, 24, 13, 0.55, 0, 2.5, 0], [80, 60, 0, 24, 12, 0.45, 1, 2, 0]],
      pavs   = [],
      wins   = [[5.94, 0, 2.8, 5.5, 3.0], [5.94, 1, 2.8, 5.5, 3.0], [16.06, 0, 2.8, 5.5, 3.0], [16.06, 1, 2.8, 5.5, 3.0], [28.0, 0, 2.8, 5.5, 3.0], [40.0, 0, 2.8, 5.5, 3.0], [7.2, 2, 2.8, 5.5, 3.0], [16.8, 2, 2.8, 5.5, 3.0], [12.0, 3, 2.8, 5.5, 3.0, 1]],
      doors  = [[11.0, 1, 3.5, 8, 0], [11.0, 0, 3.5, 8, 0], [40.0, 1, 5, 8, 1], [55.0, 1, 8, 8, 2], [55.0, 0, 8, 8, 2], [110.0, 1, 8, 8, 2, 1], [110.0, 0, 8, 8, 2, 1]],
      bays   = [[28, 1, 10, 3]],
      chims  = [[28.0, 12.0, 22.6], [11.0, 12.0, 22.6]],
      plat   = [-8, 156, 12, 0.4],
      rooms  = [[0, 22, 0], [22, 12, 1], [34, 12, 2], [46, 18, 3]]);
