// =====================================================================
//  MILWAUKEE ROAD - PLATO, MN DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company photograph.  Built: unknown (standing about 1918).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: all sizes worked out from the photograph (a door taken as 3 ft 2 in); the far end looks hipped in the photograph but is drawn with a gable; room lengths, town side and far end guessed; the scalloped boards and the lower band of upright boards left off; room lengths, town side, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
depot(blocks = [[0, 52, 0, 24, 13.5, 0.5, 1, 4, 0]],
      pavs   = [],
      wins   = [[8, 2, 2.8, 6.2, 3.8], [16, 2, 2.8, 6.2, 3.8], [42, 0, 2.8, 2.5, 7], [22, 0, 2.8, 6.2, 3.8], [12.5, 0, 2.8, 6.2, 3.8], [12, 3, 2.8, 2.5, 7]],
      doors  = [[33.5, 1, 5.4, 7.6, 1], [11.5, 1, 3.2, 7.6, 0], [33.5, 0, 5.4, 7.6, 1], [5.5, 0, 3.2, 7.6, 0]],
      bays   = [[22, 1, 9.4, 2.6]],
      chims  = [[17, 12, 23]],
      plat   = [-8, 68, 10, 0.4],
      rooms  = [[0, 17, 0], [17, 10, 1], [27, 25, 3]]);
