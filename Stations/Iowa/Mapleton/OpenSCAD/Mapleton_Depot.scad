// =====================================================================
//  MILWAUKEE ROAD - MAPLETON, IA DEPOT (Manilla - Sioux City line, 1887)
//  Rib Side Works, nightly buildings 2026-12-16.  FIRST SHAPE MODEL on the shared builder (no plan found yet - first shape) -
//  not cut into print sections.  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  KNOWN: 1980 photo (Iowa Heritage 14421): single-storey frame depot with a Mapleton station sign.
//  ERA: about 1950.
//  ESTIMATE: size 24 x 60, gable roof, plate 12 ft, openings, rooms, colours (RSW default gray).
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE:
//   waiting room 0-22 ft, agent's office 22-34 ft, freight room 34-60 ft.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side,
//  track side +y, feet).  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";

depot(blocks = [[0, 60, 0, 24, 12, 0.6, 1, 2.5, 0]],
      pavs   = [],
      wins   = [[5.5, 0, 2.8, 5.5, 3.0], [5.5, 1, 2.8, 5.5, 3.0], [16.5, 0, 2.8, 5.5, 3.0], [28.0, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[11.0, 1, 3.5, 8, 0], [11.0, 0, 3.5, 8, 0], [47.0, 0, 8, 8, 2], [47.0, 1, 8, 8, 2]],
      bays   = [[28, 1, 9, 3]],
      chims  = [[11.0, 12.0, 22.2], [28.0, 12.0, 22.2]],
      plat   = [-8, 76, 12, 0.4],
      rooms  = [[0, 22, 0], [22, 12, 1], [34, 26, 3]]);
