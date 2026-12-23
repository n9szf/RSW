// =====================================================================
//  MILWAUKEE ROAD - OSSIAN, IA DEPOT
//  Rib Side Works.  REV 2, 23 Dec 2026 (100 stations corrected).  SHAPE MODEL on the shared builder - not cut into print sections.
//  EVIDENCE: from a photograph.
//  Plan: none found; shape from the photograph.
//  Source: University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 14948 (Iowa Heritage) https://www.iowaheritage.org/items/show/14948; University of Iowa, John P. Vander Maas Railroadiana Collection, photograph 14949 (Iowa Heritage) https://www.iowaheritage.org/items/show/14949.
//  Rev 1 is kept as Notes/Ossian_Depot_rev1.scad.
//  Hand-built: listed in CUSTOM in _common/generator/make_depots.py.
//  ESTIMATE: every size, room lengths, the exact places of the openings, the sides the photograph does not show, and the colours.
//  INTERIOR (DEPOT_INTERIOR = true, DEPOT_ROOF = false to look in) - rooms ESTIMATE.
//  Shared builder ../../../_common/rsw_depot.scad (x along the track, y = 0 town side, track side +y, feet; low x is the right-hand end seen from the track).
//  SCALE 29 G, 48 O, 87 HO.
// =====================================================================
SCALE = 29;
include <../../../_common/rsw_depot.scad>
// a gable roof with its two peaks clipped back
module clipped(x0, l, y0, w, plate, rise, ov, out, clip) { e = plate - ov * rise; rz = plate + rise * w / 2; yc = y0 + w / 2; hy = clip / rise;
    module sh(o, d) hull() { for (s = [-1, 1], k = [0, 1]) { x = k ? x0 + l + out + o : x0 - out - o; translate([ft(x), ft(yc + s * (w / 2 + ov)), ft(e - d)]) cube(0.02); translate([ft(x), ft(yc + s * hy), ft(rz - clip - d)]) cube(0.02); }
        for (x = [x0 - out + clip * 1.2, x0 + l + out - clip * 1.2]) translate([ft(x), ft(yc), ft(rz - d)]) cube(0.02); }
    if (DEPOT_ROOF) paint("roof") difference() { sh(0, -0.5); sh(0.5, 0); translate([ft(x0 - out - 2), ft(y0 - ov - 1), ft(e - 5)]) cube([ft(l + 2 * out + 4), ft(w + 2 * ov + 2), ft(5)]); }
    if (DEPOT_ROOF) paint("walls") for (x = [x0, x0 + l - 0.5]) translate([ft(x), ft(yc), ft(plate)]) rotate([90, 0, 90]) linear_extrude(ft(0.5)) polygon([for (q = [[-w / 2, 0], [w / 2, 0], [hy, rise * w / 2 - clip], [-hy, rise * w / 2 - clip]]) [ft(q[0]), ft(q[1])]]); }
// roof parts written for the drawn direction (left to right seen from the track), turned round with the building
translate([ft(66), 0, 0]) mirror([1, 0, 0]) {
clipped(0, 66, 0, 24, 14.07, 0.52, 3.6, 2.6, 2.8);
}
depot(blocks = [[0, 66, 0, 24, 14.07, 0.52, 5, 3.6, 0], [34.29, 12, 12, 12, 12.05, 0, 5, 0, 4]],
      pavs   = [],
      wins   = [[59.86, 1, 2.8, 6.3, 4], [58.84, 0, 2.8, 6.3, 4], [40.29, 0, 2.8, 6.3, 4], [54.36, 1, 2.8, 6.3, 4], [7.2, 3, 2.8, 6.3, 4], [16.8, 3, 2.8, 6.3, 4], [12, 2, 4, 2, 7.6]],
      doors  = [[48.54, 1, 3, 7.4, 0], [20.32, 1, 6, 7.7, 2], [20.32, 0, 6, 7.7, 2]],
      bays   = [[40.29, 1, 9, 2.8, 1]],
      chims  = [[45.54, 12, 23.71]],
      plat   = [-8, 80, 12, 0.6],
      rooms  = [[0, 35.04, 3], [35.04, 10.5, 1], [45.54, 20.46, 0]]);
