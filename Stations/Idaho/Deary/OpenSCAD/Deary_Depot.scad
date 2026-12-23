// =====================================================================
//  MILWAUKEE ROAD - DEARY, ID DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company photograph.  Built: by 1907 (Washington, Idaho & Montana Ry).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: all sizes worked out from the photographs; the order of the openings on the track side is from them; rooms, town side and far end guessed; room lengths, town side, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
COL_BODY = "#A8322F";   // red, from the 2022 photograph of the restored depot; the 1907 colours are not known
COL_TRIM = "#23483A";   // dark green, same photograph
COL_SASH = "#23483A";
depot(blocks = [[0, 64, 0, 24, 14.7, 0.62, 0, 5, 0]],
      pavs   = [],
      wins   = [[60.6, 1, 2.8, 6, 3.9], [51.4, 1, 2.8, 6, 3.9], [34.4, 1, 2.6, 6, 3.9], [60, 0, 2.8, 6, 3.9], [52, 0, 2.8, 6, 3.9], [41.5, 0, 2.8, 6, 3.9], [8, 3, 2.8, 6, 3.9], [16, 3, 2.8, 6, 3.9], [6, 2, 2, 3, 7.4], [18, 2, 2, 3, 7.4]],
      doors  = [[56, 1, 3.2, 7.6, 0], [17, 1, 8, 8.6, 2], [17, 0, 8, 8.6, 2]],
      bays   = [[41.7, 1, 10.4, 2.6]],
      chims  = [[47, 12, 25.64]],
      plat   = [-8, 80, 12, 1],
      rooms  = [[0, 36, 3], [36, 11, 1], [47, 17, 0]]);
