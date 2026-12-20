// =====================================================================
//  MILWAUKEE ROAD - ELM GROVE, WI DEPOT (1891 (MPL plan dated 1891, J.T.W. Jennings); an earlier depot of 1864)
//  Rib Side Works, nightly buildings 2026-12-19 (evening run).  FIRST SHAPE MODEL on the shared builder - not cut into print sections.
//  Plan: Architect J.T.W. Jennings, CM&StP (MPL drawing 3774)
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.  ERA: as built.
//  ESTIMATE: (size 60 x 24 ft ESTIMATE) plate 12.5 ft, roof, every opening, room lengths, colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms: ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// COLOURS: default Milwaukee Road light gray body, dark gray trim (no colour photo found)
depot(blocks = [[0.0, 60.0, 0, 24.0, 12.5, 0.5, 0, 2.5, 0]],
      pavs   = [],
      wins   = [[7.5, 0, 2.8, 5.5, 3.0], [7.5, 1, 2.8, 5.5, 3.0], [15.0, 0, 2.8, 5.5, 3.0], [15.0, 1, 2.8, 5.5, 3.0], [22.5, 0, 2.8, 5.5, 3.0], [22.5, 1, 2.8, 5.5, 3.0], [37.5, 0, 2.8, 5.5, 3.0], [7.199999999999999, 2, 2.8, 5.5, 3.0], [16.799999999999997, 2, 2.8, 5.5, 3.0]],
      doors  = [[3.5, 1, 3.5, 8, 0], [3.5, 0, 3.5, 8, 0], [52.5, 1, 6, 8, 1], [52.5, 0, 6, 8, 1]],
      bays   = [[37.5, 1, 10, 3]],
      chims  = [[15.0, 12.0, 21.5], [37.5, 12.0, 21.5]],
      plat   = [-8, 76.0, 12, 0.4],
      rooms  = [[0.0, 30.0, 0], [30.0, 15.0, 1], [45.0, 15.0, 2]]);
