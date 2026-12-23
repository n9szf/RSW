// =====================================================================
//  MILWAUKEE ROAD - POSTVILLE, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 12295 (Iowa Heritage) https://www.iowaheritage.org/items/show/12295.
//  Rev 1 is kept as Notes/Postville_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#8E4A36";
// a flat-faced wall that stands up past the roof; pts = [across, height]
module face(x, y, pts, along = 1, t = 0.9, p = "stucco") if (DEPOT_ROOF) paint(p) translate([ft(x), ft(y), 0]) rotate([90, 0, along ? 0 : 90]) translate([0, 0, -ft(t / 2)]) linear_extrude(ft(t)) polygon([for (q = pts) [ft(q[0]), ft(q[1])]]);
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(84), 0, 0]) mirror([1, 0, 0]) {
face(-0.3, 13, concat([[13.2, 0.5], [13.2, 16.8], [8, 16.8]], [for (a = [15 : 15 : 165]) [8 * cos(a), 16.8 + 3.2 * sin(a)]], [[-8, 16.8], [-13.2, 16.8], [-13.2, 0.5]]), 0);
face(30.5, 26, [[-7, 15], [7, 15], [7, 17.6], [4, 18.8], [-4, 18.8], [-7, 17.6]]);
}
depot(blocks = [[36, 48, 0, 26, 15.6, 0, 4, 0.2, 1], [0, 36, 0, 26, 13.4, 0, 4, 0.2, 1]],
      pavs   = [],
      wins   = [[76, 1, 4, 6.2, 4], [68, 1, 4, 6.2, 4], [42, 1, 4, 6.2, 4], [76, 0, 4, 6.2, 4], [66, 0, 4, 6.2, 4], [54, 0, 4, 6.2, 4], [42, 0, 4, 6.2, 4], [13, 3, 10, 6.2, 4], [6, 1, 5, 2.4, 8, 1]],
      doors  = [[60, 1, 3.2, 7.8, 0], [47, 1, 3.2, 7.8, 0], [24, 1, 6.4, 8.4, 1, 1], [14, 1, 6.4, 8.4, 2, 1], [24, 0, 6.4, 8.4, 1, 1]],
      bays   = [[53.5, 1, 9, 2.6]],
      chims  = [[59, 13, 22], [48, 13, 22]],
      plat   = [-8, 100, 16, 0.4],
      rooms  = [[0, 12, 4], [12, 11, 1], [23, 25, 0]]);
