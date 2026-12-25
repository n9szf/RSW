// =====================================================================
//  MILWAUKEE ROAD - CHILLICOTHE, MO DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: MPL MilwRoad 7441, ICC valuation photograph, 13 May 1920.
//  Rev 1 is kept as Notes/Chillicothe_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
BRK_WALLS = [0, 2]; BRK_STEP = 9; BRK_MAX = 1.6;
// the eight-sided tower over the office
module tower8(cx, cy, a, z0, z1) if (DEPOT_ROOF) translate([ft(cx), ft(cy), 0]) rotate([0, 0, 22.5]) { R = a / cos(22.5);
    paint("brick") translate([0, 0, ft(z0)]) cylinder(r = ft(R), h = ft(z1 - z0), $fn = 8);
    paint("trim") { translate([0, 0, ft(z1 - 0.7)]) cylinder(r = ft(R + 0.5), h = ft(0.7), $fn = 8); translate([0, 0, ft(z0 + 4.2)]) cylinder(r = ft(R + 0.2), h = ft(0.4), $fn = 8); }
    paint("roof") translate([0, 0, ft(z1)]) cylinder(r1 = ft(R + 1), r2 = ft(0.2), h = ft(8.4), $fn = 8);
    for (q = [0 : 45 : 315]) rotate([0, 0, q - 22.5]) translate([ft(a + 0.03), 0, 0]) rotate([90, 0, 90]) window(2.8, 4.6, z0 + 5.4); }
// a small gable in the roof over the track side
module dormer(x, w, y, z, rise) if (DEPOT_ROOF) { paint("roof") roof_solid(x - w / 2 - 0.8, w + 1.6, 12, y - 12 + 0.8, z - 0.8 * rise, rise, 2, 0.4);
    paint("walls") translate([ft(x), ft(y), ft(z)]) rotate([90, 0, 0]) linear_extrude(ft(y - 13)) polygon([[-ft(w / 2), 0], [ft(w / 2), 0], [0, ft(rise * w / 2)]]);
    paint("sash") translate([ft(x - w / 7), ft(y + 0.05), ft(z + 0.12 * rise * w)]) cube([ft(w / 3.5), ft(0.1), ft(rise * w / 5)]); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(72), 0, 0]) mirror([1, 0, 0]) {
tower8(32, 19.5, 4.8, 12, 27.4);
dormer(12, 6, 22, 17.2, 0.8); dormer(52, 6, 22, 17.2, 0.8);
}
depot(blocks = [[0, 72, 0, 24, 15.4, 0.56, 0, 5, 2]],
      pavs   = [],
      wins   = [[65, 1, 6.4, 5.8, 4.2], [20, 1, 6.4, 5.8, 4.2], [7, 1, 6.4, 5.8, 4.2], [51.5, 1, 3, 5.8, 4.2], [64, 0, 3.2, 5.8, 4.2], [52, 0, 3.2, 5.8, 4.2], [38, 0, 3.2, 5.8, 4.2], [24, 0, 3.2, 5.8, 4.2], [8, 0, 3.2, 5.8, 4.2], [7, 2, 3.2, 5.8, 4.2], [17, 2, 3.2, 5.8, 4.2], [12, 3, 5.6, 2.2, 8]],
      doors  = [[57.5, 1, 3.4, 7.8, 0], [27, 1, 3.4, 7.8, 0], [57.5, 0, 6, 8, 1]],
      bays   = [[40, 1, 13, 3.4, 0]],
      chims  = [[31, 11, 30]],
      plat   = [-8, 88, 16, 0.5],
      rooms  = [[0, 33, 0], [33, 15, 1], [48, 24, 2]]);
