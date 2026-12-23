// =====================================================================
//  MILWAUKEE ROAD - TAOPI, MN DEPOT
//  Rib Side Works, last batch with a 1940 population (86 stations), 2026-12-22.  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company photograph.  Built: unknown (standing about 1918).
//  Plan: none found; shape from the photograph.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: length, width and the split between the passenger and freight ends are from the notes; wall height, openings and rooms worked out from the photograph; town side and far end guessed; room lengths, town side, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: Milwaukee Road default light gray body, dark gray trim (no colour evidence)
// simple trusses in the gable ends, set out at the rake
module gable_truss() if (DEPOT_ROOF) paint("trim") for (x = [0.05 - GABLE_OUT, 56 + GABLE_OUT - 0.35]) { z = 13.4; fbox(x, 5, z + 3, 0.3, 14, 0.5); fbox(x, 11.8, z + 0.6, 0.3, 0.4, 6.4);
    for (s = [-1, 1]) hull() { fbox(x, 11.8, z + 1, 0.3, 0.4, 0.4); fbox(x, 11.8 + s * 4, z + 4, 0.3, 0.4, 0.4); } }
gable_truss();
depot(blocks = [[0, 56, 0, 24, 13.4, 0.6, 1, 2, 0]],
      pavs   = [],
      wins   = [[48.6, 1, 2.8, 6, 3.9], [5.5, 3, 2.8, 6, 3.9], [18.5, 3, 2.8, 6, 3.9], [51, 0, 2.8, 6, 3.9], [45, 0, 2.8, 6, 3.9], [35, 0, 2.8, 6, 3.9], [12, 2, 2.8, 2.5, 7]],
      doors  = [[12, 3, 3.2, 7.6, 0], [15.5, 1, 6, 7.8, 2], [15.5, 0, 6, 7.8, 2]],
      bays   = [[35.5, 1, 9, 2.6]],
      chims  = [[31, 12, 24.1]],
      plat   = [-8, 72, 10, 0.5],
      rooms  = [[0, 29, 3], [29, 12, 1], [41, 15, 0]]);
