// =====================================================================
//  MILWAUKEE ROAD - TAMA, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 14570 (Iowa Heritage) https://www.iowaheritage.org/items/show/14570.
//  Rev 1 is kept as Notes/Tama_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";
depot(blocks = [[0, 84, 0, 26, 14.6, 0.62, 0, 3, 2]],
      pavs   = [[84, 24, 1, 24, 11.4, 0, 4, 1.5, 2, 2]],
      wins   = [[78, 1, 3.2, 6.4, 4.2], [70, 1, 3.2, 6.4, 4.2], [50, 1, 3.2, 6.4, 4.2], [42, 1, 3.2, 6.4, 4.2], [78, 0, 3.2, 6.4, 4.2], [70, 0, 3.2, 6.4, 4.2], [60, 0, 3.2, 6.4, 4.2], [50, 0, 3.2, 6.4, 4.2], [40, 0, 3.2, 6.4, 4.2], [6, 3, 3.2, 6.4, 4.2], [20, 3, 3.2, 6.4, 4.2], [13, 2, 5, 2.4, 8]],
      doors  = [[64, 1, 3.2, 7.8, 0], [36, 1, 3.2, 7.8, 0], [13, 3, 3.4, 7.8, 0], [22, 1, 6.4, 8.2, 1], [8, 1, 6.4, 8.2, 2], [22, 0, 6.4, 8.2, 1]],
      bays   = [[57, 1, 11, 3]],
      chims  = [[63, 13, 27.5], [51, 13, 27.5], [28, 13, 26.5]],
      plat   = [-8, 122, 16, 0.4],
      rooms  = [[0, 31, 2], [31, 20, 4], [51, 12, 1], [63, 21, 0]]);
