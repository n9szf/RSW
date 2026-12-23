// =====================================================================
//  MILWAUKEE ROAD - CHARLES CITY, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 13755 (Iowa Heritage) https://www.iowaheritage.org/items/show/13755.
//  Rev 1 is kept as Notes/Charles_City_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(116), 0, 0]) mirror([1, 0, 0]) {
if (DEPOT_ROOF) roof(86, 30, -1.5, 27, 14.9, 0.42, 0, 3.6);    // one roof over the building and the open pavilion
}
depot(blocks = [[30, 86, 0, 24, 14.4, 0.42, 0, 3.6, 2], [18, 12, -1.5, 27, 14.9, 0.42, 5, 0, 2]],
      pavs   = [[0, 18, -1.5, 27, 14.9, 0.42, 5, 0, 2, 2]],
      wins   = [[108, 1, 3, 6, 4.2], [98, 1, 3, 6, 4.2], [86, 1, 3, 6, 4.2], [80, 1, 3, 6, 4.2], [74, 1, 3, 6, 4.2], [54, 1, 3, 6, 4.2], [48, 1, 3, 6, 4.2], [42, 1, 3, 6, 4.2], [108, 0, 3, 6, 4.2], [98, 0, 3, 6, 4.2], [86, 0, 3, 6, 4.2], [74, 0, 3, 6, 4.2], [62, 0, 3, 6, 4.2], [50, 0, 3, 6, 4.2], [38, 0, 3, 6, 4.2], [12, 3, 5, 2.4, 8, 0]],
      doors  = [[92, 1, 6, 8.2, 1], [92, 0, 6, 8.2, 1], [36, 1, 3.2, 7.8, 0], [13.5, 2, 5, 7.8, 1, 1]],
      bays   = [[64, 1, 12, 3]],
      chims  = [[70, 12, 22.5]],
      plat   = [-8, 132, 14, 0.4],
      rooms  = [[0, 28, 0], [28, 12, 1], [40, 18, 4], [58, 28, 2]]);
