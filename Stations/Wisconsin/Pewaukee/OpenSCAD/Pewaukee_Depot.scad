// =====================================================================
//  MILWAUKEE ROAD - PEWAUKEE, WI DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: MPL MilwRoad 7507, ICC valuation photograph 202; MPL MilwRoad 7497, ICC valuation photograph 201.
//  Rev 1 is kept as Notes/Pewaukee_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a small gable in the roof over the track side
module dormer(x, w, y, z, rise) if (DEPOT_ROOF) { paint("roof") roof_solid(x - w / 2 - 0.8, w + 1.6, 12, y - 12 + 0.8, z - 0.8 * rise, rise, 2, 0.4);
    paint("walls") translate([ft(x), ft(y), ft(z)]) rotate([90, 0, 0]) linear_extrude(ft(y - 13)) polygon([[-ft(w / 2), 0], [ft(w / 2), 0], [0, ft(rise * w / 2)]]);
    paint("sash") translate([ft(x - w / 7), ft(y + 0.05), ft(z + 0.12 * rise * w)]) cube([ft(w / 3.5), ft(0.1), ft(rise * w / 5)]); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(70), 0, 0]) mirror([1, 0, 0]) {
dormer(22, 9, 24.8, 14.8, 1.25); dormer(40, 9, 24.8, 14.8, 1.25); dormer(58, 9, 24.8, 14.8, 1.25);
}
depot(blocks = [[0, 70, 0, 24, 15.4, 0.8, 0, 4, 0]],
      pavs   = [[70, 60, 14, 14, 11.4, 0.12, 1, 2, 6, 1], [-40, 40, 14, 14, 11.4, 0.12, 1, 2, 5, 1]],
      wins   = [[64, 1, 3, 6, 4], [46, 1, 3, 6, 4], [26, 1, 3, 6, 4], [6, 1, 3, 6, 4], [64, 0, 3, 6, 4], [52, 0, 3, 6, 4], [38, 0, 3, 6, 4], [24, 0, 3, 6, 4], [12, 3, 3, 6, 4]],
      doors  = [[57, 1, 3.2, 7.6, 0], [20, 1, 3.2, 7.6, 0], [12, 1, 6, 8, 1], [10, 0, 6, 8, 1]],
      bays   = [[36, 1, 11, 3]],
      chims  = [[52, 12, 30]],
      plat   = [-44, 176, 14, 0.5],
      rooms  = [[0, 17, 2], [17, 12, 4], [29, 14, 1], [43, 27, 0]]);
