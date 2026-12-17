// =====================================================================
//  MILWAUKEE ROAD - GUTTENBERG, IA DEPOT (1871)
//  Rib Side Works, nightly buildings 2026-12-16 (second run).  FIRST SHAPE MODEL on the shared builder (no plan found yet) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: station and freight house built 1871 on two city blocks along Third Street (NRHP MPDF 2004).
//  ERA: about 1880.
//  ESTIMATE: size 64 x 24, plate 13 ft, roof form, every opening, room lengths, colours (default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-22 ft, agent's office 22-34 ft, freight room 34-64 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
depot(blocks = [[0, 64, 0, 24, 13, 0.55, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.5, 0, 2.8, 5.5, 3.0], [5.5, 1, 2.8, 5.5, 3.0], [16.5, 0, 2.8, 5.5, 3.0], [16.5, 1, 2.8, 5.5, 3.0], [28.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[11.0, 1, 3.5, 8, 0], [11.0, 0, 3.5, 8, 0], [41.5, 1, 8, 8, 2], [41.5, 0, 8, 8, 2], [56.5, 1, 8, 8, 2], [56.5, 0, 8, 8, 2]],
      bays   = [[28.0, 1, 10, 3]],
      chims  = [[28.0, 12.0, 22.6], [11.0, 12.0, 22.6]],
      plat   = [-8, 80, 12, 0.4],
      rooms  = [[0, 22, 0], [22, 12, 1], [34, 30, 3]]);
