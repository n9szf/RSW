// =====================================================================
//  MILWAUKEE ROAD - MOUNT CARROLL, IL DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a company plan.
//  Plan: album sheet 128, November 1898 (MPL MilwRoad 6299).
//  Source: MPL MilwRoad 6299, album sheet 128, November 1898 (company drawing, private reference).
//  Rev 1 is kept as Notes/Mount_Carroll_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: the pair of windows in each gable left off; the chimney passes through the dormer roof as drawn; colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms from the plan.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
COL_PLAT = "#9A948A";
// the upright gable end that rises out of the hipped roof at each end
module gablet(x0, l, yc, hw, z, rise) if (DEPOT_ROOF) { paint("roof") roof_solid(x0, l, yc - hw - 0.8, 2 * hw + 1.6, z - 0.8 * rise, rise, 1, 0.5);
    paint("walls") for (x = [x0 + 2, x0 + l - 2.4]) translate([ft(x), ft(yc), ft(z)]) rotate([90, 0, 90]) linear_extrude(ft(0.4)) polygon([[-ft(hw), -ft(1.5)], [ft(hw), -ft(1.5)], [ft(hw), 0], [0, ft(rise * hw)], [-ft(hw), 0]]); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(60), 0, 0]) mirror([1, 0, 0]) {
gablet(0, 60, 10, 7.6, 19.9, 0.97);
}
depot(blocks = [[0, 60, 0, 20, 17.6, 0.97, 0, 6, 0], [29.8, 12.3, 10, 11.5, 19.4, 1.15, 0, 1.2, 0]],
      pavs   = [],
      wins   = [[54.62, 1, 3.2, 6, 4.4], [18.57, 1, 3.2, 6, 4.4], [53.96, 0, 3.2, 6, 4.4], [44.23, 0, 3.2, 6, 4.4], [27.86, 0, 3.2, 6, 4.4], [15.18, 0, 3.2, 6, 4.4], [10, 3, 3.2, 6, 4.4], [36, 1, 4.4, 2.6, 14.4, 1]],
      doors  = [[46.73, 1, 3.2, 8, 0], [25.65, 1, 3.2, 8, 0], [8.99, 1, 5.4, 8.4, 1]],
      bays   = [[36, 1, 11.9, 3, 0]],
      chims  = [[36, 10, 31.6]],
      plat   = [-8, 76, 14, 0.4],
      rooms  = [[0, 12, 2], [12, 17.5, 0], [29.5, 13, 1], [42.5, 17.5, 4]]);
