// =====================================================================
//  MILWAUKEE ROAD - HASTINGS, MN DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (second lot, five stations).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: MPL MilwRoad 7418, ICC valuation photograph, 1921 (built 1884, altered and enlarged 1909).
//  Rev 1 is kept as Notes/Hastings_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours; the walls look light in the photograph, so a buff brick is used. The record notes the roof was cut back on one side to clear the cars, not drawn.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
BRK_WALLS = [0, 2]; BRK_STEP = 9; BRK_MAX = 3.2;
COL_BRICK = "#B79A76";   // buff, ESTIMATE: the walls look light in the 1921 photograph
// the upright gable end that rises out of the hipped roof at each end
module gablet(x0, l, yc, hw, z, rise) if (DEPOT_ROOF) { paint("roof") roof_solid(x0, l, yc - hw - 0.8, 2 * hw + 1.6, z - 0.8 * rise, rise, 1, 0.5);
    paint("walls") for (x = [x0 + 2, x0 + l - 2.4]) translate([ft(x), ft(yc), ft(z)]) rotate([90, 0, 90]) linear_extrude(ft(0.4)) polygon([[-ft(hw), -ft(1.5)], [ft(hw), -ft(1.5)], [ft(hw), 0], [0, ft(rise * hw)], [-ft(hw), 0]]); }
// a small gable in the roof over the track side
module dormer(x, w, y, z, rise) if (DEPOT_ROOF) { paint("roof") roof_solid(x - w / 2 - 0.8, w + 1.6, 12, y - 12 + 0.8, z - 0.8 * rise, rise, 2, 0.4);
    paint("walls") translate([ft(x), ft(y), ft(z)]) rotate([90, 0, 0]) linear_extrude(ft(y - 13)) polygon([[-ft(w / 2), 0], [ft(w / 2), 0], [0, ft(rise * w / 2)]]);
    paint("sash") translate([ft(x - w / 7), ft(y + 0.05), ft(z + 0.12 * rise * w)]) cube([ft(w / 3.5), ft(0.1), ft(rise * w / 5)]); }
// a stone course round the walls, cut away at the doors; cuts = [x, y, half width]
module ring(x0, l, y0, w, z, h, out = 0.15, cuts = [], p = "stone") paint(p) difference() { fbox(x0 - out, y0 - out, z, l + 2 * out, w + 2 * out, h); fbox(x0 + 0.1, y0 + 0.1, z - 0.1, l - 0.2, w - 0.2, h + 0.2);
    for (c = cuts) fbox(c[0] - c[2], c[1] - c[2], z - 0.2, 2 * c[2], 2 * c[2], h + 0.4); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(92), 0, 0]) mirror([1, 0, 0]) {
gablet(3, 48, 15, 9.6, 20.2, 0.75);
paint("sash") for (x = [4.9, 48.7]) fbox(x, 10.6, 20.4, 0.4, 8.8, 3);
dormer(31, 17, 31.6, 15, 0.95);
ring(0, 54, 0, 30, 3, 0.5, 0.15, [[11.8, 30, 1.9], [48.5, 30, 1.9], [37, 0, 1.9], [31, 30, 5.6]]);
}
depot(blocks = [[38, 54, 0, 30, 16.1, 0.75, 0, 5.5, 2], [0, 32, 3, 24, 14.4, 0.5, 0, 4.4, 2]],
      pavs   = [],
      wins   = [[86.5, 1, 3, 6.8, 4], [74.5, 1, 3, 6.8, 4], [49.5, 1, 3, 6.8, 4], [85, 0, 3, 6.8, 4], [73, 0, 3, 6.8, 4], [61, 0, 3, 6.8, 4], [48, 0, 3, 6.8, 4], [4.5, 3, 3, 6.8, 4], [11.5, 3, 3, 6.8, 4], [18.5, 3, 3, 6.8, 4], [25.5, 3, 3, 6.8, 4], [15, 2, 3, 6.8, 4], [26, 1, 3, 5, 5, 1]],
      doors  = [[80.2, 1, 3.2, 8.6, 0], [43.5, 1, 3.2, 8.6, 0], [55, 0, 3.2, 8.6, 0], [18, 1, 6.2, 8.4, 1, 1], [6, 1, 6.2, 8.4, 2, 1], [18, 0, 6.2, 8.4, 1, 1]],
      bays   = [[61, 1, 13, 3.4, 0]],
      chims  = [[52, 17, 31]],
      plat   = [-10, 112, 16, 0.4],
      rooms  = [[0, 16, 4], [16, 15, 1], [31, 23, 0]]);
